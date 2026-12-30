# Mass and energy balance of a small alkaline electrolysis plant

**Rajat Kumar**, M.Sc. student in Power Engineering, BTU Cottbus-Senftenberg

**Portfolio and contact:** [Energy modelling projects](https://github.com/errajat060/energy-modelling-projects) · [LinkedIn](https://www.linkedin.com/in/rajat-k-914028201/) · [ResearchGate](https://www.researchgate.net/profile/Rajat-Kumar-88) · [ORCID](https://orcid.org/0009-0009-8115-8099)

[![Tests](https://github.com/errajat060/alkaline-electrolysis-plant-balance/actions/workflows/tests.yml/badge.svg)](https://github.com/errajat060/alkaline-electrolysis-plant-balance/actions/workflows/tests.yml)
[![Licence: MIT](https://img.shields.io/badge/licence-MIT-green)](LICENSE)
[![Animated page](https://img.shields.io/badge/open-animated%20page-d9730d)](https://errajat060.github.io/alkaline-electrolysis-plant-balance/)
[![Cite this work](https://img.shields.io/badge/cite-CITATION.cff-blue)](CITATION.cff)
[![Paper](https://img.shields.io/badge/paper-PDF-b31b1b)](paper/paper.pdf)
[![ORCID](https://img.shields.io/badge/ORCID-0009--0009--8115--8099-A6CE39?logo=orcid&logoColor=white)](https://orcid.org/0009-0009-8115-8099)
[![Portfolio](https://img.shields.io/badge/portfolio-12%20projects-1f5fa8)](https://github.com/errajat060/energy-modelling-projects)

[![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white)](python)
[![NumPy](https://img.shields.io/badge/NumPy-013243?logo=numpy&logoColor=white)](python)
[![pandas](https://img.shields.io/badge/pandas-150458?logo=pandas&logoColor=white)](python)
[![Matplotlib](https://img.shields.io/badge/Matplotlib-11557c)](python)
[![MATLAB](https://img.shields.io/badge/MATLAB-e16737)](matlab)
[![GAMS](https://img.shields.io/badge/GAMS-1f4e79)](gams)
[![Solver: CONOPT](https://img.shields.io/badge/solver-CONOPT-6a4c93)](gams)
[![Excel](https://img.shields.io/badge/Excel-217346)](results/calculator.xlsx)
[![Jupyter](https://img.shields.io/badge/Jupyter-F37626?logo=jupyter&logoColor=white)](notebook.ipynb)

**Run it in your browser and move the sliders:**
[![Launch on Binder](https://mybinder.org/badge_logo.svg)](https://mybinder.org/v2/gh/errajat060/alkaline-electrolysis-plant-balance/main?urlpath=lab/tree/notebook.ipynb)
[![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/errajat060/alkaline-electrolysis-plant-balance/blob/main/notebook.ipynb)

Binder needs no account; the first start can take a few minutes. Colab needs a Google account.

[Read the paper (PDF)](paper/paper.pdf) · [Open the notebook](notebook.ipynb) · [Excel calculator](results/calculator.xlsx) · [All results in Excel](results/all_results.xlsx) · [Setup guide](SETUP.md) · [Lesson](LESSON.md) · [Slides on all five studies](https://github.com/errajat060/electrolyzer-day-ahead-market-2025/raw/main/docs/overview.pptx)

![Animation of the main result](figures/animation.gif)

## New to the topic? Start here

An electrolyzer splits water into hydrogen and oxygen with electricity. Not all of the electricity ends up in the hydrogen: some becomes heat. This study follows every kilowatt-hour through a small plant and shows when the heat is a problem, when it is useful, and at which load the plant works best.

**[Open the animated page](https://errajat060.github.io/alkaline-electrolysis-plant-balance/)**: charts, sliders and a 3D view in the browser, no installation.

**Guess first:** Is an electrolyzer most efficient at full power?

<details>
<summary>Show the answer</summary>

No. This plant needs the least electricity per kilogram at about 29 % load. But below 53 % load it cools down and needs a heater, so the best point on paper is not the best point in practice.

</details>

Want to understand the calculation? The [lesson](LESSON.md) builds it up step by step.

## Results

- Full load needs 58.9 kWh/kg; the best point, heater included, is 53.2 kWh/kg at 53 % load
- Below 53 % load the stack needs a heater to stay at 80 °C
- At full load 10.0 kWh of heat per kg hydrogen leaves with the cooling water

![Main result](figures/fig2_energy_flows.png)

## One question, several programs

| Program | File | Job |
|---|---|---|
| Python (NumPy, SciPy, pandas) | [python/model.py](python/model.py) | main model |
| Python (Matplotlib) | [python/run_all.py](python/run_all.py), [python/animate.py](python/animate.py) | figures and animation |
| MATLAB R2026b | [matlab/model.m](matlab/model.m) | independent calculation |
| MATLAB R2026b | [matlab/explore.m](matlab/explore.m) | cold start solved with ode45 |
| GAMS 55 | [gams/model.gms](gams/model.gms) | optimization |
| GAMS 55 | [gams/explore.gms](gams/explore.gms) | 20 combinations of power price and running hours |
| Excel | [results/calculator.xlsx](results/calculator.xlsx) | change an input, see the result, no code needed |
| Python and JavaScript (Plotly) | [python/reading_page.py](python/reading_page.py), [open the page](https://errajat060.github.io/alkaline-electrolysis-plant-balance/) | animated reading page with sliders |
| Excel | [results/all_results.xlsx](results/all_results.xlsx) | all result tables in one file |
| VS Code | [.vscode/tasks.json](.vscode/tasks.json) | **Terminal > Run Task** starts Python, GAMS, MATLAB or the comparison |
| Jupyter | [notebook.ipynb](notebook.ipynb) | short guided tour |
| Input values | [INPUTS.md](INPUTS.md) | every input with its source |
| Run logs | [logs](logs) | what Python, GAMS and MATLAB printed in the last run |
| Lesson | [LESSON.md](LESSON.md) | the idea explained step by step, with code and an exercise |
| LaTeX | [paper/paper.tex](paper/paper.tex) | paper |

### Same question, same answer

| Result | Python | MATLAB | GAMS | Excel |
|---|---|---|---|---|
| Electricity at full load, kWh/kg | 58.930 | 58.930 |  | 58.930 |
| Cold start at full load, h | 0.628 | 0.628 |  |  |
| Lowest cost at 40 EUR/MWh and 4000 h, EUR/kg | 4.3696 |  | 4.3696 |  |

An empty field means that the program was not used for this number. The [tests](tests) compare the programs after every change, GitHub runs them on Linux and Windows, and I ran them on a Mac.

## Knowledge used in this project

**Engineering and economics:** thermodynamics and electrochemistry of electrolysis, mass and energy balances, heat transfer, differential equations, nonlinear optimization, cost analysis.

**Software:** Python, NumPy, SciPy, pandas, Matplotlib, Jupyter, MATLAB, GAMS, Excel, LaTeX, Git and GitHub Actions.

## Data

The CSV and JSON files in `results/` were produced by the programs in this repository and may be reused under the MIT licence. Input values taken from other people are cited where they are used; my own assumptions are marked as assumed in the tables of the paper.

## Run it

```bash
pip install -r requirements.txt
python python/run_all.py
python python/animate.py
python python/reading_page.py
python -m pytest tests
```

In MATLAB run `matlab/model.m` and `matlab/explore.m`; no toolbox is needed. In GAMS open the folder `gams` and run the two `.gms` files; the free demo licence is enough. New to these programs? The [setup guide](SETUP.md) explains every step.

## Where the question comes from

It is based on the public thesis topics of the Chair of Thermal Energy Technology at BTU Cottbus-Senftenberg: *Modellierung der Stoff- und Energiebilanzen einer alkalischen Elektrolyse-Anlage* ([list of topics](https://www.b-tu.de/fg-thermische-energietechnik/lehre/abschlussarbeiten)). This is an independent working paper. It is not peer reviewed, and it is not a publication of the university or the chair.

## Thanks to the authors this work relies on

### BTU Cottbus-Senftenberg

- N. P. Sakkas, F. Gillung, K. Thummar, R. Abang, and L. Röntzsch, "Advanced pressurized alkaline water electrolysis at high temperatures up to 130 °C," *International Journal of Hydrogen Energy*, vol. 149, Art. no. 150075, 2025, doi: 10.1016/j.ijhydene.2025.150075. https://doi.org/10.1016/j.ijhydene.2025.150075
- F. Gillung, H. S. Dhanani, K. Thummar, B. Bonfanti, A. Ramunni, R. Thür, and L. Röntzsch, "Experimental evaluation of state-of-the-art electrode and separator materials under advanced alkaline water electrolysis operation conditions," *International Journal of Hydrogen Energy*, vol. 267, Art. no. 156997, 2026, doi: 10.1016/j.ijhydene.2026.156997. https://doi.org/10.1016/j.ijhydene.2026.156997
- K. Danila, P. Kunz, and L. Röntzsch, "Low-temperature electrolysis model optimized for improved performance in dynamic simulations," *International Journal of Hydrogen Energy*, vol. 223, Art. no. 154294, 2026, doi: 10.1016/j.ijhydene.2026.154294. https://doi.org/10.1016/j.ijhydene.2026.154294
- K. Danila, P. Kunz, and L. Röntzsch, "Dynamic Operation of Low‐Temperature Electrolyzer Systems in Modular Large‐Scale Chemical Plants," *Chemie Ingenieur Technik*, vol. 97, pp. 525–535, 2025, doi: 10.1002/cite.202400140. https://doi.org/10.1002/cite.202400140
- A. Reimann, P. Kohlenbach, L. Röntzsch, and C. Schneider, "Neural network-based model predictive control for waste heat recovery from PEM electrolysis with heat pumps," *Energy Conversion and Management*, vol. 356, Art. no. 121305, 2026, doi: 10.1016/j.enconman.2026.121305. https://doi.org/10.1016/j.enconman.2026.121305

### Other sources

- BTU Cottbus-Senftenberg, Chair of Thermal Energy Technology (2026). Topics for theses (in German), page dated 26.03.2026. https://www.b-tu.de/fg-thermische-energietechnik/lehre/abschlussarbeiten
- O. Ulleberg, "Modeling of advanced alkaline electrolyzers: a system simulation approach," *International Journal of Hydrogen Energy*, vol. 28, pp. 21–33, 2003, doi: 10.1016/s0360-3199(02)00033-2. https://doi.org/10.1016/s0360-3199(02)00033-2
- R. L. LeRoy, C. T. Bowen, and D. J. LeRoy, "The Thermodynamics of Aqueous Water Electrolysis," *Journal of The Electrochemical Society*, vol. 127, pp. 1954–1962, 1980, doi: 10.1149/1.2130044. https://doi.org/10.1149/1.2130044
- R. Qi, J. Li, J. Lin, Y. Song, J. Wang, Q. Cui, Y. Qiu, M. Tang, and J. Wang, "Design of the PID temperature controller for an alkaline electrolysis system with time delays," 2022, arXiv:2210.00801. https://arxiv.org/abs/2210.00801
- N. Cantisani, T. K. S. Ritschel, C. A. Thilker, H. Madsen, and J. B. Jørgensen, "Modeling, scientific computing and optimal control for renewable energy systems with storage," 2022, arXiv:2212.08842. https://arxiv.org/abs/2212.08842
- M. Sánchez, E. Amores, D. Abad, L. Rodríguez, and C. Clemente-Jul, "Aspen Plus model of an alkaline electrolysis system for hydrogen production," *International Journal of Hydrogen Energy*, vol. 45, pp. 3916–3929, 2020, doi: 10.1016/j.ijhydene.2019.12.027. https://doi.org/10.1016/j.ijhydene.2019.12.027
- S. Pöyhönen, A. Ibáñez-Rioja, G. Sakas, A. Kosonen, V. Ruuskanen, P. Kauranen, J. Ahola, J. Kiilavuo, and A. Krimer, "Dynamic mass- and energy-balance simulation model of an industrial-scale atmospheric alkaline water electrolyzer," *Energy*, vol. 322, Art. no. 135602, 2025, doi: 10.1016/j.energy.2025.135602. https://doi.org/10.1016/j.energy.2025.135602
- L. Cammann, A. Perera, V. Alstad, and J. Jäschke, "An Advanced Regulatory Control Structure for the Flexible Operation of Alkaline Water Electrolyzers in the Day-Ahead Electricity Market," *Industrial & Engineering Chemistry Research*, vol. 65, pp. 7635–7649, 2026, doi: 10.1021/acs.iecr.5c04232. https://doi.org/10.1021/acs.iecr.5c04232

## Limits

See the section *Limitations* in the paper.

## The other studies in this series

- [How much pressure should an AEM electrolysis stack deliver?](https://github.com/errajat060/high-pressure-aem-stack-design)
- [Which metal hydride pair compresses hydrogen best with low-grade heat?](https://github.com/errajat060/metal-hydride-compressor-screening)
- [Pipeline or on-site electrolysis? Hydrogen for a 100 MW consumer in south-west Germany](https://github.com/errajat060/hydrogen-pipeline-vs-onsite-germany)
- [What is a flexible electrolyzer worth on the German electricity market of 2025?](https://github.com/errajat060/electrolyzer-day-ahead-market-2025)

## Licence

Code, text and figures: [MIT](LICENSE).
