load_system('fl_lib'); load_system('nesl_utility'); s = "";
want = ["Thermal Elements" "Temperature Source" "DC Current Source" "Electrical Reference" "Solver Configuration" "PS-Simulink Converter"];
for lib = ["fl_lib" "nesl_utility"]
  for c = string(find_system(char(lib), 'LookUnderMasks', 'none', 'BlockType', 'SimscapeBlock')).'
    if ~contains(c, want), continue, end
    try d = string(fieldnames(get_param(char(c), 'ObjectParameters'))); catch, d = "?"; end
    try m = string(get_param(char(c), 'MaskNames')).'; catch, m = "?"; end
    try p = strjoin(string({get_param(char(c), 'PortHandles')}), ''); catch, p = ""; end
    m = m(~endsWith(m, ["_unit" "_conf" "_specify" "_priority" "_prompt"]));
    s = s + replace(c, newline, " ") + " : " + strjoin(m, ",") + "%0A";
  end
end
fprintf('::notice title=probe::%s\n', s);
