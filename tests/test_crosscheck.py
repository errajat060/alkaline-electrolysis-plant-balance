import sys; from pathlib import Path; H = Path(__file__).resolve().parent.parent; sys.path.insert(0, str(H/'python'))
import numpy as np, pandas as pd; from model import *
def test_matlab():
    m = pd.read_csv(H/'results/matlab_balance.csv'); r = plant(m['load'].values*P['i_nom'])
    for a, b in (('U', 'u'), ('mH2', 'm_h2'), ('sec', 'sec'), ('Qcool', 'q_cool')): assert np.allclose(m[a], r[b], rtol=1e-6)
def test_gams():
    g = pd.read_csv(H/'results/gams_optimum.csv').iloc[0]; i, c, _, _ = cheapest_current(); assert abs(g.i_A_m2 - i) < 2 and abs(g.cost_EUR_kg - c) < 1e-5
def test_mass_balance():
    r = plant(np.linspace(300, 2800, 20)); assert np.allclose(r['m_h2o'], r['m_h2'] + r['m_o2'], rtol=1e-9)
def test_energy_balance():
    r = plant(2350.0); assert np.isclose(r['p_dc'], r['p_h2'] + r['q_loss'] + r['q_cool'])
def test_best_load_with_heater():
    # with an electric heater the lowest demand lies where the stack just keeps itself warm; the MATLAB balance has no better point
    x = np.linspace(.1, 1, 901); r = plant(x*P['i_nom']); total = r['sec'] + np.maximum(-r['q_cool'], 0)/1e3/r['m_h2']
    assert abs(x[total.argmin()] - self_heating_load(80)) < 2e-3
    m = pd.read_csv(H/'results/matlab_balance.csv'); assert (m.sec + np.maximum(-m.Qcool, 0)/1e3/m.mH2).min() >= total.min() - 1e-6
