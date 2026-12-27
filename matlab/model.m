% Alkaline electrolysis plant: steady balance in MATLAB, independent of the Python code.
% Parameters: Qi et al. (2022), arXiv:2210.00801; Faraday efficiency: arXiv:2212.08842.
F = 96485.33; R = 8.314462; MH2 = 2.01588e-3; Utn = 1.481;
N = 26; A = 0.196; pbar = 16; Tamb = 25; T = 80; inom = 2350;
load = (0.1:0.1:1.2)'; i = load*inom;
K = T + 273.15;
pw = 10^(8.07131 - 1730.63/(233.426 + T))*1.333224e-3;
Urev = 1.5184 - 1.5421e-3*K + 9.523e-5*K*log(K) + 9.84e-8*K^2 + R*K/(2*F)*1.5*log(pbar - pw);
U = Urev + (1.71e-4 - 1.96e-7*T)*i + 0.16*log10((-0.24 + 26.23/T + 139.88/T^2)*i + 1);
j2 = (i/10).^2; etaF = 0.98*j2./(250 + j2);
Pdc = N*A*i.*U; nH2 = etaF.*N*A.*i/(2*F); mH2 = nH2*MH2*3600;
Pac = Pdc/0.95 + 0.03*Pdc;
Qloss = 1.1*(8*(T - Tamb) + 0.8*5.670374e-8*(K^4 - (Tamb + 273.15)^4)) + (T - Tamb)/0.04;
Qcool = Pdc - nH2*2*F*Utn - Qloss;
sec = Pac/1000./mH2;
tab = table(load, i, U, etaF, Pac, mH2, sec, Qcool);
disp(tab)
q = @(x) N*A*x*inom.*(Urev + (1.71e-4 - 1.96e-7*T)*x*inom + 0.16*log10((-0.24 + 26.23/T + 139.88/T^2)*x*inom + 1)) ...
    - 0.98*(x*inom/10).^2./(250 + (x*inom/10).^2)*N*A.*x*inom*Utn - Qloss;
fprintf('self heating load %.6f\n', fzero(q, [0.02 1.5]));
here = fileparts(mfilename('fullpath'));
writetable(tab, fullfile(here, '..', 'results', 'matlab_balance.csv'));
f = figure('Color', 'w', 'Position', [100 100 760 420]);
yyaxis left;  plot(load*100, sec, 'o-', 'LineWidth', 1.6); ylabel('Specific energy, kWh/kg H_2')
yyaxis right; plot(load*100, Qcool/1000, 's-', 'LineWidth', 1.6); ylabel('Heat to cooling, kW')
xlabel('Load, % of nominal current'); grid on; title('Alkaline plant, 80 C (MATLAB)')
exportgraphics(f, fullfile(here, '..', 'figures', 'matlab_balance.png'), 'Resolution', 160);
