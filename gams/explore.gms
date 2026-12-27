$title How electricity price and running hours change the best current density (NLP)
* Data: Qi et al. (2022), arXiv:2210.00801. Plant cost per electrode area is an assumption.
$offdigit
scalars
  T      stack temperature C            / 80 /
  pel    electricity price EUR per kWh  / 0.0893 /
  capex  plant cost EUR per m2          / 9000 /
  crf    annuity plus fixed OM per year / 0.1258 /
  flh    full load hours                / 5000 /
  pbar   pressure bar                   / 16 /
  Urev, K, pw;
K = T + 273.15;
pw = 10**(8.07131 - 1730.63/(233.426 + T))*1.333224e-3;
Urev = 1.5184 - 1.5421e-3*K + 9.523e-5*K*log(K) + 9.84e-8*K*K + 8.314462*K/(2*96485.33)*1.5*log(pbar - pw);
variable cost hydrogen cost EUR per kg;
positive variables i current density A per m2, U cell voltage V, ef Faraday efficiency, m hydrogen kg per m2 and h, sec kWh per kg;
equations dU, dF, dM, dS, obj;
dU..  U =e= Urev + (1.71e-4 - 1.96e-7*T)*i + 0.16*log10((-0.24 + 26.23/T + 139.88/sqr(T))*i + 1);
dF..  ef*(250 + sqr(i/10)) =e= 0.98*sqr(i/10);
dM..  m =e= ef*i/(2*96485.33)*2.01588e-3*3600;
dS..  sec*m =e= i*U*(1/0.95 + 0.03)/1000;
obj.. cost*m =e= pel*sec*m + capex*crf/flh;
i.lo = 500; i.up = 8000; i.l = 3000; U.lo = 1; U.l = 2; ef.l = 0.98; ef.up = 1; m.lo = 1e-4; m.l = 0.1; sec.lo = 30; sec.l = 55; cost.lo = 0; cost.l = 6;
model best / all /;
sets a price step / 1*5 /, b running hours step / 1*4 /;
parameters pa(a) EUR per kWh / 1 0.02, 2 0.04, 3 0.06, 4 0.0893, 5 0.12 /, fb(b) hours / 1 2000, 2 4000, 3 6000, 4 8000 /;
file out / '../results/gams_price_hours.csv' /; put out; out.nd = 6; put 'price_EUR_kWh,flh,i_A_m2,cost_EUR_kg' /;
loop((a,b), pel = pa(a); flh = fb(b); solve best using nlp minimizing cost;
  abort$(best.modelstat > 2) 'no optimum found';
  put pel:0:4 ',' flh:0:0 ',' i.l:0:4 ',' cost.l:0:6 /; );
putclose;
