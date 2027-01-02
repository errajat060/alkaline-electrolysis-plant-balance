load_system('fl_lib'); load_system('nesl_utility'); s = "";
for b = ["fl_lib/Thermal/Thermal Elements" "fl_lib/Thermal/Thermal Sources" "fl_lib/Thermal/Thermal Sensors" "fl_lib/Electrical/Electrical Sources" "fl_lib/Electrical/Electrical Sensors" "fl_lib/Electrical/Electrical Elements"]
  for c = string(find_system(char(b), 'SearchDepth', 1, 'Type', 'Block')).'
    if c == b, continue, end
    p = get_param(char(c), 'PortHandles'); d = string(fieldnames(get_param(char(c), 'DialogParameters')));
    d = d(~endsWith(d, ["_unit" "_conf" "_specify" "_priority" "_prompt"]));
    s = s + replace(c, newline, " ") + " L" + numel(p.LConn) + " R" + numel(p.RConn) + " : " + strjoin(d, ",") + newline;
  end
end
id = fopen('results/probe.txt', 'w'); fprintf(id, '%s', s); fclose(id);
