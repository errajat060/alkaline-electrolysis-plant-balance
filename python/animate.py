"""Animation: what happens to the electricity when the load goes up and down."""
import numpy as np
from matplotlib.animation import FuncAnimation, PillowWriter
from model import *; from style import *
from pathlib import Path
H = Path(__file__).resolve().parent.parent
plt.rcParams.update({"font.size": 11, "legend.fontsize": 9, "lines.linewidth": 2})
def save(fig, draw, frames, fps=15): FuncAnimation(fig, draw, frames=frames, blit=False).save(H/"figures/animation.gif", writer=PillowWriter(fps=fps), dpi=90)
x = np.linspace(.1, 1.2, 60); r = plant(x*P['i_nom']); path = np.r_[np.arange(60), np.full(10, 59), np.arange(59, -1, -1)]
fig, (a, b) = plt.subplots(1, 2, figsize=(9, 4), gridspec_kw=dict(width_ratios=[1.3, 1]))
def draw(f):
    k = path[f]; a.clear(); b.clear(); cold = r['q_cool'][k] < 0
    a.plot(x*100, r['sec'], color='#c9d6e6'); a.plot(x[:k + 1]*100, r['sec'][:k + 1], color=BLUE); a.plot(x[k]*100, r['sec'][k], 'o', color=BLUE, ms=11)
    a.set(xlabel='Load, %', ylabel='Electricity, kWh per kg hydrogen', ylim=(48, 72), title=f'{r["sec"][k]:.1f} kWh per kg at {100*x[k]:.0f} % load')
    v = [r['p_h2'][k]/1e3, r['q_loss'][k]/1e3, abs(r['q_cool'][k])/1e3]
    b.bar(['Hydrogen', 'Lost heat', 'Heater' if cold else 'Cooling water'], v, color=[BLUE, GREY, RED if cold else ORANGE], width=.6)
    b.set(ylim=(0, 23), ylabel='Power, kW', title='Too cold: heater on' if cold else 'Warm enough: heat to spare'); fig.tight_layout()
save(fig, draw, len(path))
