$title Current density with the lowest hydrogen cost, alkaline electrolysis (NLP)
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
solve best using nlp minimizing cost;
display i.l, U.l, sec.l, cost.l;
file out / '../results/gams_optimum.csv' /; put out; out.nd = 6;
put 'i_A_m2,U_V,sec_kWh_kg,cost_EUR_kg' /; put i.l:0:4, ',' U.l:0:6, ',' sec.l:0:6, ',' cost.l:0:6 /; putclose;
