function run_cases()
%RUN_CASES Part load, standby and restart with the Simscape plant.
%   Writes results/simscape_load.csv and results/simscape_standby.csv.
%   tests/test_simscape.py compares both with Python. Run build_model first.
here = fileparts(mfilename("fullpath"));
old = cd(here); back = onCleanup(@() cd(old));
name = "alkaline_plant";
load_system(["alkaline_lib", name]);
t = readtable("parameters.csv", "TextType", "string", "Delimiter", ",");
value = @(n) t.value(t.name == n);
toGrid = 1/value("rectifier") + value("auxiliaries");      % grid power per DC power

% 1. Steady state at several loads. Cooling is positive, heating negative.
load_share = (1:-0.1:0.3).';
rows = zeros(numel(load_share), 4);
for k = 1:numel(load_share)
    r = run(name, [0 load_share(k); 36000 load_share(k)], 36000, 3000);
    rows(k, :) = [load_share(k), r.power(end), r.control(end), r.h2(end)*3600];
end
writetable(array2table(rows, "VariableNames", ["load", "dc_power_W", "cooling_W", "h2_kg_h"]), ...
    fullfile("..", "results", "simscape_load.csv"));

% 2. Standby: no current, the heater holds 80 °C
stop = [1 2 4 8 12 24 48].';
hold = run(name, [0 0; 48*3600 0], 48*3600, 3000);
energy = cumtrapz(hold.time, -hold.control)/3.6e6;
standby = interp1(hold.time, energy, stop*3600);

% 3. Cool down without heater, then restart at full load
n = numel(stop); temperature = zeros(n, 1); restart_h = zeros(n, 1); restart_kWh = zeros(n, 1);
for k = 1:n
    start = stop(k)*3600;
    r = run(name, [0 0; start 0; start 1; start + 4*3600 1], start + 4*3600, 0);
    temperature(k) = interp1(r.time, r.T, start) - 273.15;
    after = r.time > start;
    time = r.time(after); T = r.T(after); grid = r.power(after)*toGrid;
    warm = find(T >= 353.15 - 1e-3, 1);
    restart_h(k) = (time(warm) - start)/3600;
    restart_kWh(k) = trapz(time(1:warm), grid(1:warm) - grid(end))/3.6e6;
end
result = table(stop, temperature, standby, restart_h, restart_kWh, ...
    'VariableNames', ["stop_h", "temperature_C", "standby_kWh", "restart_h", "restart_kWh"]);
writetable(result, fullfile("..", "results", "simscape_standby.csv"));
disp(array2table(rows, "VariableNames", ["load", "dc_power_W", "cooling_W", "h2_kg_h"]));
disp(result);
end

function r = run(name, load_share, stop, heater)
in = Simulink.SimulationInput(name);
in = in.setVariable("load_share", load_share, "Workspace", name);
in = in.setVariable("heater_max", heater, "Workspace", name);
in = in.setModelParameter("StopTime", string(stop));
out = sim(in);
s = out.simlog.Alkaline_stack;
[r.time, first] = unique(s.v.series.time, "last");
pick = @(v) v(first);
r.power = pick(s.v.series.values("V").*s.i.series.values("A"));
r.h2 = pick(s.h2.series.values("kg/s"));
r.T = pick(out.simlog.Stack_and_separator.T.series.values("K"));
r.control = pick(out.simlog.Cooler_and_heater.Q.series.values("W"));
end
