% Cold start of the alkaline plant with the MATLAB solver ode45, compared later with the simple Euler steps in Python.
F = 96485.33; R = 8.314462; Utn = 1.481; N = 26; A = 0.196; pbar = 16; Tamb = 25; inom = 2350; Cth = 266e3;
pw = @(T) 10.^(8.07131 - 1730.63./(233.426 + T))*1.333224e-3;
Urev = @(T) 1.5184 - 1.5421e-3*(T + 273.15) + 9.523e-5*(T + 273.15).*log(T + 273.15) + 9.84e-8*(T + 273.15).^2 + R*(T + 273.15)/(2*F)*1.5.*log(pbar - pw(T));
U = @(i,T) Urev(T) + (1.71e-4 - 1.96e-7*T).*i + 0.16*log10((-0.24 + 26.23./T + 139.88./T.^2).*i + 1);
eta = @(i) 0.98*(i/10).^2./(250 + (i/10).^2);
loss = @(T) 1.1*(8*(T - Tamb) + 0.8*5.670374e-8*((T + 273.15).^4 - (Tamb + 273.15)^4)) + (T - Tamb)/0.04;
load = [0.6; 0.7; 0.8; 0.9; 1.0]; warm_up_h = zeros(5, 1);
fig = figure('Color', 'w', 'Position', [100 100 760 420]); hold on; grid on
for k = 1:5
    i = load(k)*inom; dT = @(t,T) (N*A*i*U(i,T) - eta(i)*N*A*i*Utn - loss(T))/Cth;
    [t, T] = ode45(dT, [0 40*3600], Tamb, odeset('Events', @warm, 'RelTol', 1e-9, 'AbsTol', 1e-9));
    warm_up_h(k) = t(end)/3600; plot(t/3600, T, 'LineWidth', 1.6, 'DisplayName', sprintf('%.0f %% load', 100*load(k)))
end
tab = table(load, warm_up_h); disp(tab); here = fileparts(mfilename('fullpath'));
writetable(tab, fullfile(here, '..', 'results', 'matlab_warm_up.csv'));
xlabel('Time after cold start, h'); ylabel('Stack temperature, \circC'); legend('Location', 'southeast'); title('Cold start solved with ode45 (MATLAB)')
exportgraphics(fig, fullfile(here, '..', 'figures', 'matlab_warm_up.png'), 'Resolution', 160);
function [value, isterminal, direction] = warm(~, T)                  % stop when the stack has reached 80 C
value = T - 80; isterminal = 1; direction = 0;
end
