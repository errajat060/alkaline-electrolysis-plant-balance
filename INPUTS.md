# Input values and where they come from

The values stand in [python/model.py](python/model.py). "Own assumption" means that I chose the value and no source proves it.

| Input | Value | Source |
|---|---|---|
| Cells and electrode area | 26 cells, 0.196 m² each | [Qi et al. (2022)](https://arxiv.org/abs/2210.00801) |
| Voltage curve | r1 = 1.71e-4, r2 = -1.96e-7, s = 0.16, t1 = -0.24, t2 = 26.23, t3 = 139.88 | [Qi et al. (2022)](https://arxiv.org/abs/2210.00801) |
| Faraday efficiency at 80 °C | f1 = 250 mA²/cm⁴, f2 = 0.98 | [Cantisani et al. (2022)](https://arxiv.org/abs/2212.08842) |
| Heat capacity, stack and separator | 120 and 146 kJ/K | [Qi et al. (2022)](https://arxiv.org/abs/2210.00801) |
| Heat resistance of the separator | 0.04 K/W | [Qi et al. (2022)](https://arxiv.org/abs/2210.00801) |
| Pressure and nominal current | 16 bar, 2350 A/m² | own assumption |
| Rectifier and auxiliaries | 95 %, 3 % of the DC power | own assumption |
| Heat loss by convection | 8 W/(m² K) | own assumption |
| Plant cost | 9000 EUR per m² of electrode | own assumption |

The Simscape model reads its values from [simscape/parameters.csv](simscape/parameters.csv), which lists the origin of every value.

All references of the study are in the [README](README.md#thanks-to-the-authors-this-work-relies-on) and in the [paper](paper/paper.pdf).
