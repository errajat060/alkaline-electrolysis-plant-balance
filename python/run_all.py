"""Creates every number and figure of the paper."""
import json
from pathlib import Path
import numpy as np, pandas as pd
from model import *; from style import *
H = Path(__file__).resolve().parent.parent
x = np.arange(.1, 1.25, .1); r = plant(x*P['i_nom']); pd.DataFrame({'load': x, **r}).to_csv(H/'results/python_balance.csv', index=False)
f = lambda d: {k: float(v) for k, v in d.items()}
out = dict(full=f(plant(P['i_nom'])), half=f(plant(P['i_nom']/2)), sec_min=float(min(plant(np.linspace(.1, 1, 901)*P['i_nom'])['sec'])),
           load_sec_min=float(np.linspace(.1, 1, 901)[np.argmin(plant(np.linspace(.1, 1, 901)*P['i_nom'])['sec'])]))
g = np.linspace(.1, 1, 901); rg = plant(g*P['i_nom']); tot = rg['sec'] + np.maximum(-rg['q_cool'], 0)/1e3/rg['m_h2']   # an electric heater replaces the missing heat
out['sec_min_heater'] = float(tot.min()); out['load_sec_min_heater'] = float(g[tot.argmin()])
out['self_heating'] = {str(t): self_heating_load(t) for t in (60, 70, 80, 90)}
out['self_heating_half_loss'] = self_heating_load(80, dict(P, r_sep=.08, h=4.0, eps=.4))
out['warm_up_h'] = {str(l): float(warm_up(l)[-1, 0]) for l in (.6, .8, 1.0)}
out['best'] = {f'{p}': cheapest_current(price=p)[:2] for p in (.04, .06, .0893, .12)}
out['balance_error_kg_h'] = float(out['full']['m_h2o'] - out['full']['m_h2'] - out['full']['m_o2'])
json.dump(out, open(H/'results/results.json', 'w'), indent=1); print(json.dumps(out))
l = np.linspace(.08, 1.2, 300); r = plant(l*P['i_nom'])
fig, ax = plt.subplots(); ax.plot(l*100, r['sec'], color=BLUE, label='Electrolysis plant'); ax.plot(l*100, r['sec'] + np.maximum(-r['q_cool'], 0)/1e3/r['m_h2'], color=ORANGE, ls='--', label='With electric heater'); ax.legend(); ax.set(xlabel='Load, % of nominal current', ylabel='Electricity, kWh per kg H$_2$', ylim=(48, 70)); fig.tight_layout(); fig.savefig(H/'figures/fig1_energy.png')
fig, ax = plt.subplots(); full = r['p_ac']
ax.stackplot(l*100, r['p_h2']/1e3, r['q_loss']/1e3, np.maximum(r['q_cool'], 0)/1e3, (r['p_ac'] - r['p_dc'])/1e3, colors=[BLUE, GREY, ORANGE, '#c9c9c9'], labels=['Hydrogen (HHV)', 'Heat to ambient', 'Heat to cooling water', 'Rectifier and auxiliaries'])
ax.plot(l*100, r['p_ac']/1e3, 'k--', lw=1.3, label='Electricity from grid'); ax.set(xlabel='Load, % of nominal current', ylabel='Power, kW'); ax.legend(fontsize=6.5, loc='upper left'); fig.tight_layout(); fig.savefig(H/'figures/fig2_energy_flows.png')
fig, ax = plt.subplots()
for s, c in ((1.0, BLUE), (.8, ORANGE), (.6, GREEN)): w = warm_up(s); ax.plot(w[:, 0], w[:, 1], color=c, label=f'{s:.0%} load')
ax.set(xlabel='Time after cold start, h', ylabel='Stack temperature, °C'); ax.legend(); fig.tight_layout(); fig.savefig(H/'figures/fig3_warm_up.png')
