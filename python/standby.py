"""After a stop: keep the plant hot with a heater, or let it cool down and restart?

Cooling and restart are solved with SciPy. simscape/ holds the same plant as a physical network.
Writes results/python_standby.csv and, if the Simscape results exist, figures/fig4_standby.png.
"""

import pandas as pd
from pathlib import Path
from scipy.integrate import solve_ivp
from model import P, plant, heat_loss

H = Path(__file__).resolve().parent.parent
STOPS = [1, 2, 4, 8, 12, 24, 48]  # hours without power
SET = 80.0  # C


def cool_down(hours, t0=SET, p=P):
    """Temperature after a stop. Only the heat losses act."""
    r = solve_ivp(
        lambda _, t: -heat_loss(t, p) / p["c_th"],
        (0, hours * 3600),
        [t0],
        "LSODA",
        rtol=1e-9,
        atol=1e-9,
    )
    return float(r.y[0, -1])


def restart(t0, load=1.0, p=P):
    """Time to 80 C (h) at constant current, and the extra grid electricity (kWh) against a hot plant.

    The hydrogen is the same in both cases, because the current is the same."""
    i = load * p["i_nom"]
    hot = float(plant(i, SET, p)["p_ac"])

    def rate(_, y):
        r = plant(i, y[0], p)
        return [float(r["q_cool"]) / p["c_th"], float(r["p_ac"]) - hot]

    def warm(_, y):
        return y[0] - SET
    warm.terminal = True
    r = solve_ivp(
        rate, (0, 40 * 3600), [t0, 0.0], "LSODA", rtol=1e-9, atol=1e-9, events=warm
    )
    return float(r.t[-1] / 3600), float(r.y[1, -1] / 3.6e6)


def table():
    rows = []
    for h in STOPS:
        t = cool_down(h)
        time, extra = restart(t)
        rows.append(
            dict(
                stop_h=h,
                temperature_C=t,
                standby_kWh=heat_loss(SET) * h / 1e3,
                restart_h=time,
                restart_kWh=extra,
            )
        )
    return pd.DataFrame(rows)


def figure(py, sim):
    import matplotlib

    matplotlib.use("Agg")
    import matplotlib.pyplot as plt

    fig, (a, b) = plt.subplots(1, 2, figsize=(8.4, 3.4), layout="constrained")
    a.plot(py.stop_h, py.standby_kWh, color="#d9730d", label="Keep hot with a heater")
    a.plot(
        py.stop_h, py.restart_kWh, color="#0f766e", label="Let it cool, then restart"
    )
    a.plot(sim.stop_h, sim.standby_kWh, "o", color="#d9730d", mfc="w")
    a.plot(sim.stop_h, sim.restart_kWh, "o", color="#0f766e", mfc="w")
    b.plot(py.stop_h, 60 * py.restart_h, color="#0f766e", label="Python")
    b.plot(
        sim.stop_h, 60 * sim.restart_h, "o", color="#0f766e", mfc="w", label="Simscape"
    )
    a.set(
        xlabel="Length of the stop, h",
        ylabel="Extra electricity, kWh",
        xlim=(0, 50),
        ylim=(0, None),
    )
    b.set(
        xlabel="Length of the stop, h",
        ylabel="Time until 80 °C again, min",
        xlim=(0, 50),
        ylim=(0, None),
    )
    for ax in (a, b):
        ax.grid(alpha=0.25)
        ax.spines[["top", "right"]].set_visible(False)
        ax.legend(frameon=False, loc="upper left" if ax is a else "lower right")
    fig.savefig(H / "figures/fig4_standby.png", dpi=200)


if __name__ == "__main__":
    t = table()
    print(t.round(3).to_string(index=False))
    t.to_csv(H / "results/python_standby.csv", index=False)
    f = H / "results/simscape_standby.csv"
    if f.exists():
        figure(t, pd.read_csv(f))
