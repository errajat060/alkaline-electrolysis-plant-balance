"""The saved Simscape results must match Python. Simscape needs a licence and does not run here."""
import csv
import sys
from pathlib import Path

import numpy as np
import pandas as pd

H = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(H / "python"))
from model import P, plant  # noqa: E402
from standby import table  # noqa: E402


def test_part_load():
    sim = pd.read_csv(H / "results/simscape_load.csv")
    r = plant(sim["load"].values * P["i_nom"])
    assert np.allclose(sim.dc_power_W, r["p_dc"], rtol=1e-4)
    assert np.allclose(sim.h2_kg_h, r["m_h2"], rtol=1e-4)
    assert np.allclose(sim.cooling_W, r["q_cool"], atol=10)


def test_standby_and_restart():
    sim, py = pd.read_csv(H / "results/simscape_standby.csv"), table()
    assert np.allclose(sim.temperature_C, py.temperature_C, atol=0.02)
    assert np.allclose(sim.standby_kWh, py.standby_kWh, rtol=0.01, atol=0.03)
    assert np.allclose(sim.restart_h, py.restart_h, atol=0.02)
    assert np.allclose(sim.restart_kWh, py.restart_kWh, atol=0.01)


def test_saved_python_table_is_current():
    saved = pd.read_csv(H / "results/python_standby.csv")
    assert np.allclose(saved, table(), rtol=1e-6)


def test_parameter_table_matches_python():
    with open(H / "simscape/parameters.csv", encoding="utf-8") as f:
        rows = list(csv.DictReader(f))
    p = {r["name"]: float(r["value"]) for r in rows}
    same = dict(cells="n_cell", area="area", r1="r1", r2="r2", s="s", t1="t1", t2="t2", t3="t3", f1="f1", f2="f2",
                pressure="p_bar", heat_capacity="c_th", surface="a_stack", convection="h", separator="r_sep",
                rectifier="eta_rect", auxiliaries="aux")
    for name, key in same.items():
        assert np.isclose(p[name], P[key]), name
    assert np.isclose(p["nominal_current"], P["i_nom"] * P["area"])
    assert np.isclose(p["radiation"], P["eps"] * 5.670374e-8)
    assert {r["origin"] for r in rows} <= {"published", "assumed", "calculated"}
