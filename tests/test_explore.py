"""Extra studies: ode45 against Euler steps, GAMS grid against a fine search in Python."""
import sys; from pathlib import Path; H = Path(__file__).resolve().parent.parent; sys.path.insert(0, str(H/'python'))
import numpy as np, pandas as pd; from model import *
def test_ode45():
    for r in pd.read_csv(H/'results/matlab_warm_up.csv').itertuples(): assert np.isclose(warm_up(r.load)[-1, 0], r.warm_up_h, rtol=5e-3)
def test_gams_grid():
    for r in pd.read_csv(H/'results/gams_price_hours.csv').itertuples(): assert np.isclose(cheapest_current(price=r.price_EUR_kWh, flh=r.flh)[1], r.cost_EUR_kg, atol=1e-5)
