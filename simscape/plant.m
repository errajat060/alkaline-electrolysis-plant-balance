% Cold start of an alkaline electrolyzer as a Simscape network: a current source feeds the stack, and the stack warms the plant.
% The stack is the component in +electrolyzer. All other blocks come from the Simscape Foundation library. Needs Simulink and Simscape.
here = fileparts(mfilename('fullpath')); old = cd(here);
ssc_build electrolyzer
model = 'electrolyzer_plant'; if bdIsLoaded(model), close_system(model, 0); end
new_system(model); load_system('electrolyzer_lib'); load_system('fl_lib'); load_system('nesl_utility'); load_system('simulink');
add = @(from, name, box, varargin) add_block(from, [model '/' name], 'Position', box, varargin{:});
heat = 'fl_lib/Thermal/Thermal Elements/'; power = 'fl_lib/Electrical/';
add([power 'Electrical Sources/DC Current Source'], 'rectifier', [60 120 100 180]);
add([power 'Electrical Elements/Electrical Reference'], 'ground', [68 230 92 254]);
add('electrolyzer_lib/Alkaline electrolyzer stack', 'stack', [200 110 280 190]);
add('nesl_utility/Solver Configuration', 'solver', [130 230 170 254]);
add([heat 'Thermal Mass'], 'stack and separator', [380 60 420 100], 'mass', '1', 'sp_heat', '266000', 'T', '298.15', 'T_specify', 'on', 'T_priority', 'High');
add([heat 'Convective Heat Transfer'], 'air around the stack', [470 110 510 150], 'area', '1.1', 'heat_tr_coeff', '8');
add([heat 'Radiative Heat Transfer'], 'radiation', [470 190 510 230], 'area', '1.1', 'rad_tr_coeff', num2str(0.8*5.670374e-8, 12));
add([heat 'Thermal Resistance'], 'separator wall', [470 270 510 310], 'resistance', '0.04');
add('fl_lib/Thermal/Thermal Sources/Temperature Source', 'room', [600 190 640 230], 'temperature', '298.15');
add('nesl_utility/PS-Simulink Converter', 'to kg per s', [330 240 350 264], 'Unit', 'kg/s');
add('simulink/Continuous/Integrator', 'hydrogen', [380 232 420 272]);
add('simulink/Sinks/To Workspace', 'made', [380 320 440 350], 'VariableName', 'made', 'SaveFormat', 'Timeseries');
wire = @(a, p, b, q) simscape.addConnection([model '/' a], p, [model '/' b], q);
wire('rectifier', 'n', 'stack', 'p'); wire('rectifier', 'p', 'stack', 'n'); wire('ground', 'V', 'stack', 'n'); wire('solver', 'port', 'stack', 'n');
wire('stack', 'H', 'stack and separator', 'M');
for b = ["air around the stack" "radiation" "separator wall"], wire('stack', 'H', char(b), 'A'); wire(char(b), 'B', 'room', 'A'); end
add_line(model, 'stack/RConn2', 'to kg per s/LConn1', 'autorouting', 'on'); add_line(model, 'to kg per s/1', 'hydrogen/1'); add_line(model, 'hydrogen/1', 'made/1', 'autorouting', 'on');
set_param(model, 'Solver', 'ode15s', 'RelTol', '1e-7', 'MaxStep', '60', 'SimscapeLogType', 'all', 'SimscapeLogName', 'simlog', 'SimscapeLogLimitData', 'off', 'ReturnWorkspaceOutputs', 'on');

v = [];
for load = [1 0.8 0.6]
  set_param([model '/rectifier'], 'i0', num2str(load*2350*0.196, 12)); set_param(model, 'StopTime', num2str(3600*(1 + 2*(load < 1) + 1*(load < 0.7))));
  out = sim(model); T = out.simlog.stack_and_separator.T.series; t = T.time; c = T.values('K') - 273.15; U = out.simlog.stack.v.series.values('V'); k = find(c >= 80, 1);
  at = @(y) y(k-1) + (80 - c(k-1))*(y(k) - y(k-1))/(c(k) - c(k-1)); m = out.made; kg = interp1(m.Time, squeeze(m.Data), at(t));
  v = [v at(t)/3600 U(1) at(U) kg]; %#ok<AGROW>
end
fprintf('%.10g ', v); fprintf('\n'); id = fopen(fullfile(here, '..', 'results', 'simscape.json'), 'w');
fprintf(id, '{"version": "%s", "values": [%s]}\n', version, strjoin(arrayfun(@(a) sprintf('%.10g', a), v, 'UniformOutput', false), ', ')); fclose(id);
save_system(model, fullfile(here, [model '.slx'])); if ~isempty(getenv('DISPLAY')), print(['-s' model], '-dpng', '-r150', fullfile(here, 'model.png')); end, cd(old);
