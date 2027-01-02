function build_model()
%BUILD_MODEL Build the Simscape model alkaline_plant.slx from this script.
%   Every value comes from parameters.csv, which also says where it comes from.
%   Needs Simulink and Simscape.
here = fileparts(mfilename("fullpath"));
old = cd(here); back = onCleanup(@() cd(old));
name = "alkaline_plant";
close_system(name, 0);
source = dir("+alkaline/*.ssc"); library = dir("alkaline_lib.slx");
if isempty(library) || any([source.datenum] > library.datenum), ssc_build alkaline, end
load_system(["simulink", "fl_lib", "nesl_utility", "alkaline_lib"]);
new_system(name); load_system(name);

t = readtable("parameters.csv", "TextType", "string", "Delimiter", ",");
ws = get_param(name, "ModelWorkspace");
for k = 1:height(t), assignin(ws, t.name(k), t.value(k)); end
assignin(ws, "load_share", [0 1; 1 1]);

set_param(name, "Solver", "ode23t", "RelTol", "1e-6", "AbsTol", "1e-6", "MaxStep", "300", ...
    "StopTime", "1", "ReturnWorkspaceOutputs", "on");

own = string(find_system("alkaline_lib", "Type", "block")); flat = replace(own, newline, " ");
util = string(find_system("nesl_utility", "Type", "block")); flatUtil = replace(util, newline, " ");
toPS = util(endsWith(flatUtil, "Simulink-PS Converter"));
fromPS = util(endsWith(flatUtil, "PS-Simulink Converter"));
b = @(block) name + "/" + block;
add = @(source, block, position, varargin) add_block(source, b(block), "Position", position, varargin{:});
heat = "fl_lib/Thermal/Thermal Elements/";

% Electricity
add("simulink/Sources/From Workspace", "Load", [30 205 100 235], "VariableName", "load_share", ...
    "Interpolate", "on", "ZeroCross", "on", "OutputAfterFinalValue", "Holding final value");
add("simulink/Math Operations/Gain", "Nominal current", [140 200 190 240], "Gain", "nominal_current");
add(toPS, "PS current", [230 210 250 230], "Unit", "A");
add(own(contains(flat, "rectifier")), "Rectifier", [300 185 380 255]);
add(own(contains(flat, "electrolyzer stack")), "Alkaline stack", [480 170 600 270]);
add("fl_lib/Electrical/Electrical Elements/Electrical Reference", "Ground", [430 320 450 340]);
add(util(endsWith(flatUtil, "Solver Configuration")), "Solver", [340 320 390 350]);
for n = ["cells" "area" "r1" "r2" "s" "t1" "t2" "t3" "f1" "f2" "pressure" "U_tn"]
    set_param(b("Alkaline stack"), n, n);
end

% Heat storage and heat losses
add(heat + "Thermal Mass", "Stack and separator", [700 110 740 150], "mass", "1", ...
    "sp_heat", "heat_capacity", "T_specify", "on", "T_priority", "High", "T", "start_temperature", "T_unit", "K");
add(heat + "Convective Heat Transfer", "Convection", [860 130 900 170], "area", "surface", "heat_tr_coeff", "convection");
add(heat + "Radiative Heat Transfer", "Radiation", [860 220 900 260], "area", "surface", "rad_tr_coeff", "radiation");
add(heat + "Thermal Resistance", "Separator wall", [860 310 900 350], "resistance", "separator");
add("fl_lib/Thermal/Thermal Sources/Temperature Source", "Surroundings", [1020 360 1060 400], ...
    "temperature", "ambient", "temperature_unit", "K");

% Cooler and electric heater: one controlled heat flow
add("fl_lib/Thermal/Thermal Sources/Controlled Heat Flow Rate Source", "Cooler and heater", [860 420 900 460]);
add("fl_lib/Thermal/Thermal Sensors/Temperature Sensor", "Thermometer", [700 420 740 460]);
add(heat + "Thermal Reference", "Absolute zero", [780 480 800 500]);
add(fromPS, "Measured temperature", [200 510 220 530], "Unit", "K");
add("simulink/Sources/Constant", "Setpoint", [200 570 270 595], "Value", "temperature_set");
add("simulink/Math Operations/Sum", "Error", [320 510 340 530], "Inputs", "|+-");
add("simulink/Continuous/PID Controller", "PI controller", [400 500 470 540], "Controller", "PI", "P", "Kp", "I", "Ki", ...
    "InitialConditionForIntegrator", "0", "LimitOutput", "on", "UpperSaturationLimit", "cooler_max", ...
    "LowerSaturationLimit", "-heater_max", "AntiWindupMode", "clamping");
add(toPS, "PS heat", [540 510 560 530], "Unit", "W");
lines = ["Load/1" "Nominal current/1"; "Nominal current/1" "PS current/1"; "Measured temperature/1" "Error/1"; ...
    "Setpoint/1" "Error/2"; "Error/1" "PI controller/1"; "PI controller/1" "PS heat/1"];
for k = 1:height(lines), add_line(name, lines(k, 1), lines(k, 2), "autorouting", "on"); end

links = {
    "PS current", "", "Rectifier", "u"
    "Rectifier", "p", "Alkaline stack", "p"
    "Rectifier", "n", "Alkaline stack", "n"
    "Rectifier", "n", "Ground", "V"
    "Rectifier", "n", "Solver", ""
    "Alkaline stack", "H", "Stack and separator", "M"
    "Alkaline stack", "H", "Convection", "A"
    "Alkaline stack", "H", "Radiation", "A"
    "Alkaline stack", "H", "Separator wall", "A"
    "Alkaline stack", "H", "Cooler and heater", "A"
    "Alkaline stack", "H", "Thermometer", "A"
    "Convection", "B", "Surroundings", "A"
    "Radiation", "B", "Surroundings", "A"
    "Separator wall", "B", "Surroundings", "A"
    "Cooler and heater", "B", "Surroundings", "A"
    "Thermometer", "B", "Absolute zero", ""
    "Thermometer", "T", "Measured temperature", ""
    "PS heat", "", "Cooler and heater", "S"
    };
for k = 1:size(links, 1)
    try
        simscape.addConnection(b(links{k, 1}), port(b(links{k, 1}), links{k, 2}), ...
            b(links{k, 3}), port(b(links{k, 3}), links{k, 4}), "autorouting", "on");
    catch err
        error("Connection %s.%s to %s.%s: %s", links{k, :}, err.message);
    end
end
set_param(name, "SimscapeLogType", "all", "SimscapeLogName", "simlog", "SimscapeLogLimitData", "off");
save_system(name, fullfile(here, name + ".slx"));
print("-s" + name, "-dpng", "-r200", fullfile("..", "figures", "simscape_model.png"));
fprintf("built %s.slx with %d parameters\n", name, height(t));
end

function p = port(block, p)
% An empty name means the only port
if p == ""
    list = simscape.connectionPortProperties(block);
    p = string(list(end).Name);
end
end
