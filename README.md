# Mass and energy balance of a small alkaline electrolysis plant

**Rajat Kumar**, M.Sc. student in Power Engineering, BTU Cottbus-Senftenberg

[Read the paper (PDF)](paper/paper.pdf) · [Open the notebook](notebook.ipynb)

The question comes from the public thesis topics of the Chair of Thermal Energy Technology at BTU Cottbus-Senftenberg: *Modellierung der Stoff- und Energiebilanzen einer alkalischen Elektrolyse-Anlage* ([list of topics](https://www.b-tu.de/fg-thermische-energietechnik/lehre/abschlussarbeiten)). This is an independent working paper. It is not peer reviewed, and it is not a publication of the university or the chair.

## Results

- Full load needs 58.9 kWh/kg; the best point is 51.2 kWh/kg at 29 % load
- Below 53 % load the stack needs a heater to stay at 80 °C
- At full load 10.0 kWh of heat per kg hydrogen leaves with the cooling water

![Main result](figures/fig2_energy_flows.png)

## The same model in three programs

| Program | File | Job |
|---|---|---|
| Python (NumPy, SciPy with HiGHS, pandas) | [python/model.py](python/model.py) | main model, all figures |
| MATLAB R2026b | [matlab/model.m](matlab/model.m) | independent calculation, own figure |
| GAMS 55 | [gams/model.gms](gams/model.gms) | optimization |
| Jupyter | [notebook.ipynb](notebook.ipynb) | short guided tour |

The tests compare the results of all three programs.

## Run it

```bash
pip install -r requirements.txt
python python/run_all.py
python -m pytest tests
```

In MATLAB run `matlab/model.m`. In GAMS open the folder `gams` and run `model.gms`; the free demo licence is enough.

## Work from BTU Cottbus-Senftenberg that this study builds on or relates to

- Sakkas, N. P., Gillung, F., Thummar, K., Abang, R., Röntzsch, L. (2025). Advanced pressurized alkaline water electrolysis at high temperatures up to 130 °C. International Journal of Hydrogen Energy 149, 150075. https://doi.org/10.1016/j.ijhydene.2025.150075
- Gillung, F., Dhanani, H. S., Thummar, K., Bonfanti, B., Ramunni, A., Thür, R., Röntzsch, L. (2026). Experimental evaluation of state-of-the-art electrode and separator materials under advanced alkaline water electrolysis operation conditions. International Journal of Hydrogen Energy 267, 156997. https://doi.org/10.1016/j.ijhydene.2026.156997
- Danila, K., Kunz, P., Röntzsch, L. (2026). Low-temperature electrolysis model optimized for improved performance in dynamic simulations. International Journal of Hydrogen Energy 223, 154294. https://doi.org/10.1016/j.ijhydene.2026.154294
- Danila, K., Kunz, P., Röntzsch, L. (2025). Dynamic Operation of Low‐Temperature Electrolyzer Systems in Modular Large‐Scale Chemical Plants. Chemie Ingenieur Technik 97, 525-535. https://doi.org/10.1002/cite.202400140
- Reimann, A., Kohlenbach, P., Röntzsch, L., Schneider, C. (2026). Neural network-based model predictive control for waste heat recovery from PEM electrolysis with heat pumps. Energy Conversion and Management 356, 121305. https://doi.org/10.1016/j.enconman.2026.121305

## Other sources

- BTU Cottbus-Senftenberg, Chair of Thermal Energy Technology (2026). Topics for theses (in German), page dated 26.03.2026. https://www.b-tu.de/fg-thermische-energietechnik/lehre/abschlussarbeiten
- Ulleberg, O. (2003). Modeling of advanced alkaline electrolyzers: a system simulation approach. International Journal of Hydrogen Energy 28, 21-33. https://doi.org/10.1016/s0360-3199(02)00033-2
- LeRoy, R. L., Bowen, C. T., LeRoy, D. J. (1980). The Thermodynamics of Aqueous Water Electrolysis. Journal of The Electrochemical Society 127, 1954-1962. https://doi.org/10.1149/1.2130044
- Qi, R., Li, J., Lin, J., Song, Y., Wang, J., Cui, Q., Qiu, Y., Tang, M., Wang, J. (2022). Design of the PID temperature controller for an alkaline electrolysis system with time delays. arXiv:2210.00801. https://arxiv.org/abs/2210.00801
- Cantisani, N., Ritschel, T. K. S., Thilker, C. A., Madsen, H., Jørgensen, J. B. (2022). Modeling, scientific computing and optimal control for renewable energy systems with storage. arXiv:2212.08842. https://arxiv.org/abs/2212.08842
- Sánchez, M., Amores, E., Abad, D., Rodríguez, L., Clemente-Jul, C. (2020). Aspen Plus model of an alkaline electrolysis system for hydrogen production. International Journal of Hydrogen Energy 45, 3916-3929. https://doi.org/10.1016/j.ijhydene.2019.12.027
- Pöyhönen, S., Ibáñez-Rioja, A., Sakas, G., Kosonen, A., Ruuskanen, V., Kauranen, P., Ahola, J., Kiilavuo, J., Krimer, A. (2025). Dynamic mass- and energy-balance simulation model of an industrial-scale atmospheric alkaline water electrolyzer. Energy 322, 135602. https://doi.org/10.1016/j.energy.2025.135602
- Cammann, L., Perera, A., Alstad, V., Jäschke, J. (2026). An Advanced Regulatory Control Structure for the Flexible Operation of Alkaline Water Electrolyzers in the Day-Ahead Electricity Market. Industrial & Engineering Chemistry Research 65, 7635-7649. https://doi.org/10.1021/acs.iecr.5c04232

## Limits

See the section *Limits* in the paper. Assumed inputs are marked as assumed in its tables.

## Licence

Code, text and figures: [MIT](LICENSE).
