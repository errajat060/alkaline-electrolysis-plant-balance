"""Mass and energy balance of a small alkaline electrolysis plant (5 Nm3/h).

Cell voltage and geometry: Qi et al. (2022), arXiv:2210.00801, tables C.4 and C.5.
Faraday efficiency form:   f1, f2 at 80 C as listed in arXiv:2212.08842.
Reversible voltage:        standard correlation (LeRoy et al., 1980).
"""
import numpy as np

F, R, M_H2, M_H2O, M_O2 = 96485.33, 8.314462, 2.01588e-3, 18.01528e-3, 31.9988e-3
LHV = 241.82e3 / M_H2 / 3.6e6      # kWh/kg
HHV = 285.83e3 / M_H2 / 3.6e6
U_TN = 1.481                       # V, thermoneutral voltage (liquid water, 25 C)

P = dict(n_cell=26, area=0.196, r1=1.71e-4, r2=-1.96e-7, s=0.16, t1=-0.24, t2=26.23, t3=139.88,
         f1=250.0, f2=0.98,                         # mA2/cm4, -
         a_stack=1.1, eps=0.8, h=8.0,               # m2, -, W/m2K (assumed natural convection)
         r_sep=0.04,                                # K/W, separator to ambient
         c_th=120e3 + 146e3,                        # J/K, stack + separator
         eta_rect=0.95, aux=0.03,                   # assumed rectifier efficiency, auxiliaries as share of DC power
         p_bar=16.0, t_amb=25.0, i_nom=2350.0)      # bar (assumed), C, A/m2 (gives about 5 Nm3/h)

def u_rev(t, p_bar=1.0):
    k = t + 273.15
    u0 = 1.5184 - 1.5421e-3*k + 9.523e-5*k*np.log(k) + 9.84e-8*k**2
    pw = p_sat(t)
    return u0 + R*k/(2*F)*np.log(np.maximum(p_bar - pw, 1e-6)**1.5)

def p_sat(t):
    """Water vapour pressure in bar (Antoine, 1-100 C). KOH lowers it further; ignored."""
    return 10**(8.07131 - 1730.63/(233.426 + t))*1.333224e-3

def cell_voltage(i, t, p=P):
    ohm = (p['r1'] + p['r2']*t)*i
    act = p['s']*np.log10((p['t1'] + p['t2']/t + p['t3']/t**2)*i + 1)
    return u_rev(t, p['p_bar']) + ohm + act

def eta_faraday(i, p=P):
    j2 = (np.asarray(i, float)/10)**2               # A/m2 -> mA/cm2
    return p['f2']*j2/(p['f1'] + j2)

def heat_loss(t, p=P):
    k, a = t + 273.15, p['t_amb'] + 273.15
    return p['a_stack']*(p['h']*(t - p['t_amb']) + p['eps']*5.670374e-8*(k**4 - a**4)) + (t - p['t_amb'])/p['r_sep']

def plant(i, t=80.0, p=P):
    """Steady state balance at current density i (A/m2) and stack temperature t (C)."""
    i = np.asarray(i, float); I = i*p['area']; u = cell_voltage(i, t, p); ef = eta_faraday(i, p)
    p_dc = p['n_cell']*I*u
    n_h2 = ef*p['n_cell']*I/(2*F)
    m_h2 = n_h2*M_H2*3600
    y = p_sat(t)/(p['p_bar'] - p_sat(t))            # mol water per mol dry gas at stack outlet
    m_h2o_feed = n_h2*M_H2O*3600                    # vapour is condensed at the separator and returned
    m_evap = 1.5*n_h2*y*M_H2O*3600
    p_h2 = n_h2*2*F*U_TN                            # chemical power (HHV)
    p_ac = p_dc/p['eta_rect'] + p['aux']*p_dc
    q_loss = heat_loss(t, p)
    q_cool = p_dc - p_h2 - q_loss                   # usable (or missing, if negative) heat
    return dict(i=i, u=u, eta_f=ef, p_dc=p_dc, p_ac=p_ac, m_h2=m_h2, v_h2=n_h2*22.414e-3*3600,
                m_o2=0.5*n_h2*M_O2*3600, m_h2o=m_h2o_feed, m_evap=m_evap, p_h2=p_h2,
                q_loss=np.full_like(i, q_loss), q_cool=q_cool,
                sec=p_ac/1e3/m_h2, eta_hhv=p_h2/p_ac, eta_heat=(p_h2 + np.maximum(q_cool, 0))/p_ac)

def self_heating_load(t=80.0, p=P):
    """Load (share of nominal current) above which the stack keeps its temperature without a heater."""
    lo, hi = 0.02, 1.5
    f = lambda x: float(plant(x*p['i_nom'], t, p)['q_cool'])
    for _ in range(80):
        m = (lo + hi)/2
        lo, hi = (m, hi) if f(m) < 0 else (lo, m)
    return hi

def warm_up(load=1.0, t0=25.0, t_end=80.0, dt=10.0, p=P):
    """Explicit Euler warm-up of the lumped stack and separator. Returns time (h) and temperature."""
    t, out = t0, [(0.0, t0)]; n = 0
    while t < t_end and n < 40000:
        t += dt*float(plant(load*p['i_nom'], t, p)['q_cool'])/p['c_th']; n += 1; out.append((n*dt/3600, t))
    return np.array(out)

def cheapest_current(price=0.0893, capex_m2=9000.0, crf=0.0858+0.04, flh=5000.0, t=80.0, p=P):
    """Current density with the lowest hydrogen cost. capex_m2: assumed plant cost per m2 electrode area."""
    i = np.arange(500, 8000.5, 1.0); r = plant(i, t, p)
    cost = price*r['sec'] + capex_m2*p['area']*p['n_cell']*crf/(r['m_h2']*flh)
    k = int(np.argmin(cost)); return float(i[k]), float(cost[k]), i, cost
