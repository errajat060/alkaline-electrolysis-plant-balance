# Mass and energy balance of a small alkaline electrolysis plant

**Rajat Kumar**, M.Sc. student in Power Engineering, BTU Cottbus-Senftenberg

**Portfolio and contact:** [Energy modelling projects](https://github.com/errajat060/energy-modelling-projects) · [Website](https://errajat060.github.io/energy-modelling-projects/) · [LinkedIn](https://www.linkedin.com/in/rajat-k-914028201/) · [ResearchGate](https://www.researchgate.net/profile/Rajat-Kumar-88) · [ORCID](https://orcid.org/0009-0009-8115-8099)

<a href="https://errajat060.github.io/energy-modelling-projects/#watch-alkaline-electrolysis-plant-balance"><img src="https://errajat060.github.io/energy-modelling-projects/scenes/alkaline-electrolysis-plant-balance.svg" width="560" alt="Moving drawing. From full load downwards the plant needs less electricity per kg. At very low load the stack cools down and needs a heater. The best point is 53 % load, with 53.2 kWh/kg."></a>

**[Try it with your own numbers](https://errajat060.github.io/energy-modelling-projects/try/#alkaline-electrolysis-plant-balance)** · **[Watch how it works in three steps](https://errajat060.github.io/energy-modelling-projects/#watch-alkaline-electrolysis-plant-balance)** · [Interactive hub with all projects and case studies](https://errajat060.github.io/energy-modelling-projects/hub/)

**Read this study on one page:** [English](https://errajat060.github.io/alkaline-electrolysis-plant-balance/) · [Deutsch](https://errajat060.github.io/alkaline-electrolysis-plant-balance/de/) · [Italiano](https://errajat060.github.io/alkaline-electrolysis-plant-balance/it/). The page can also read itself aloud.

**A real project on this topic:** [the electrolysis plant in Lingen](https://errajat060.github.io/energy-modelling-projects/hub/#case-lingen). It belongs to other companies. My case study has the published facts, sources and one calculation.

[![Tests](https://github.com/errajat060/alkaline-electrolysis-plant-balance/actions/workflows/tests.yml/badge.svg)](https://github.com/errajat060/alkaline-electrolysis-plant-balance/actions/workflows/tests.yml)
[![Code: MIT licence](https://img.shields.io/badge/code-MIT%20licence-green)](LICENSE)
[![Texts and figures: ask first](https://img.shields.io/badge/texts%20and%20figures-ask%20first-6953DA)](LICENSE-CONTENT.md)
[![Animated page](https://img.shields.io/badge/open-animated%20page-d9730d)](https://errajat060.github.io/alkaline-electrolysis-plant-balance/)
[![Paper](https://img.shields.io/badge/paper-PDF-b31b1b)](paper/paper.pdf)
[![ORCID](https://img.shields.io/badge/ORCID-0009--0009--8115--8099-A6CE39?logo=orcid&logoColor=white)](https://orcid.org/0009-0009-8115-8099)
[![Portfolio](https://errajat060.github.io/energy-modelling-projects/badge.svg)](https://errajat060.github.io/energy-modelling-projects/)

[![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white)](python)
[![NumPy](https://img.shields.io/badge/NumPy-013243?logo=numpy&logoColor=white)](python)
[![pandas](https://img.shields.io/badge/pandas-150458?logo=pandas&logoColor=white)](python)
[![Matplotlib](https://img.shields.io/badge/Matplotlib-11557c)](python)
[![MATLAB](https://img.shields.io/badge/MATLAB-e16737)](matlab)
[![Simulink](https://img.shields.io/badge/Simulink-e16737)](simscape)
[![Simscape](https://img.shields.io/badge/Simscape-e16737)](simscape)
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
- After a stop it is cheaper to let the plant cool down than to keep it hot: a 4-hour stop costs 0.6 kWh instead of 9.0 kWh

![Main result](figures/fig2_energy_flows.png)

## The plant in Simscape: keep it hot or let it cool?

![Simscape model](figures/simscape_model.png)

Blue lines are electric, orange lines carry heat. The stack and the rectifier are [my own Simscape components](simscape/+alkaline).
Heat storage, convection, radiation and the separator wall are blocks from the Simscape library. A Simulink PI controller
heats or cools to hold 80 °C.

![Standby or restart](figures/fig4_standby.png)

| Length of the stop | Temperature after the stop | Keep hot with a heater | Extra electricity for a restart | Time until 80 °C |
|---:|---:|---:|---:|---:|
| 1 h | 57 °C | 2.2 kWh | 0.17 kWh | 19 min |
| 4 h | 31 °C | 9.0 kWh | 0.61 kWh | 34 min |
| 12 h | 25 °C | 26.9 kWh | 0.75 kWh | 38 min |

At full load the stack makes more heat than it loses. During a restart this heat warms the stack instead of the cooling water.
The extra electricity only covers the higher voltage of a cold stack. Simscape and Python agree within 0.01 kWh and about one minute.

This counts electricity only. Gas purity at low temperature and the wear from heating and cooling are left out, and they
can be reasons to keep a real plant warm.

[simscape/parameters.csv](simscape/parameters.csv) lists all 27 values and says if they are published, calculated or assumed.

### Simscape and Simulink skills used

| Skill | Where to see it |
|---|---|
| Writing own components in the Simscape language | [stack](simscape/+alkaline/stack.ssc), [rectifier](simscape/+alkaline/rectifier.ssc) |
| Connecting electric and heat networks in one model | [the picture above](figures/simscape_model.png) |
| Heat storage, convection, radiation and conduction | library blocks, connected in [build_model.m](simscape/build_model.m) |
| PI control in Simulink with limits and anti-windup | one controller for heating and cooling in [build_model.m](simscape/build_model.m) |
| Building a model from a script, so that it can be repeated | [build_model.m](simscape/build_model.m) |
| Running several cases from a script | eight loads and seven stop lengths in [run_cases.m](simscape/run_cases.m) |
| Keeping all values in one table with their origin | [parameters.csv](simscape/parameters.csv), 27 values |
| Checking the model against a second program | [test_simscape.py](tests/test_simscape.py) compares it with Python |

## One question, several programs

| Program | File | Job |
|---|---|---|
| Python (NumPy, SciPy, pandas) | [python/model.py](python/model.py) | main model |
| Python (Matplotlib) | [python/run_all.py](python/run_all.py), [python/animate.py](python/animate.py) | figures and animation |
| MATLAB R2026b | [matlab/model.m](matlab/model.m) | independent calculation |
| MATLAB R2026b | [matlab/explore.m](matlab/explore.m) | cold start solved with ode45 |
| Simulink and Simscape R2026b | [simscape](simscape) | the plant as a physical network: part load, standby, restart |
| Python (SciPy) | [python/standby.py](python/standby.py) | standby or restart, calculated a second time |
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
| Cold start at full load, h | 0.628 | 0.628 (Simscape 0.628) |  |  |
| Lowest cost at 40 EUR/MWh and 4000 h, EUR/kg | 4.3696 |  | 4.3696 |  |

An empty field means that the program was not used for this number. The [tests](tests) compare the programs after every change, and GitHub runs them on Linux and Windows.

## Knowledge used in this project

**Engineering and economics:** thermodynamics and electrochemistry of electrolysis, mass and energy balances, heat transfer, differential equations, nonlinear optimization, cost analysis.

**Software:** Python, NumPy, SciPy, pandas, Matplotlib, Jupyter, MATLAB, Simulink, Simscape (own components), GAMS, Excel, LaTeX, Git and GitHub Actions.

## Data

The CSV and JSON files in `results/` were produced by the programs in this repository. Please [ask me](../LICENSE-CONTENT.md) before you reuse them. Input values taken from other people are cited where they are used; my own assumptions are marked as assumed in the tables of the paper.

## Run it

```bash
pip install -r requirements.txt
python python/run_all.py
python python/animate.py
python python/reading_page.py
python -m pytest tests
```

In MATLAB run `matlab/model.m` and `matlab/explore.m`; no toolbox is needed. For the Simscape model, run `build_model` and `run_cases` in the folder `simscape`, then `python python/standby.py` for the figure. This needs Simulink and Simscape. In GAMS open the folder `gams` and run the two `.gms` files; the free demo licence is enough. New to these programs? The [setup guide](SETUP.md) explains every step.

## Where the question comes from

It is based on the public list of topics of the Chair of Thermal Energy Technology at BTU Cottbus-Senftenberg: *Modellierung der Stoff- und Energiebilanzen einer alkalischen Elektrolyse-Anlage* ([list of topics](https://www.b-tu.de/fg-thermische-energietechnik/lehre/abschlussarbeiten)). This is an independent working paper. It is not peer reviewed, and it is not a publication of the university or the chair.

## Thanks to the authors this work relies on

The [paper](paper/paper.pdf) names the authors, with DOIs, whose data and ideas I use. Thank you for making them available.

## Limits

See the section *Limitations* in the paper.

## The other studies in this series

- [How much pressure should an AEM electrolysis stack deliver?](https://github.com/errajat060/high-pressure-aem-stack-design)
- [Which metal hydride pair compresses hydrogen best with low-grade heat?](https://github.com/errajat060/metal-hydride-compressor-screening)
- [Pipeline or on-site electrolysis? Hydrogen for a 100 MW consumer in south-west Germany](https://github.com/errajat060/hydrogen-pipeline-vs-onsite-germany)
- [What is a flexible electrolyzer worth on the German electricity market of 2025?](https://github.com/errajat060/electrolyzer-day-ahead-market-2025)

<!-- related -->
## Related projects

- [How much hydrogen is left when ammonia is split?](https://github.com/errajat060/ammonia-cracking-hydrogen-yield)
- [Does a larger electrolyzer pay off, and what is its oxygen worth?](https://github.com/errajat060/electrolyzer-size-and-oxygen)
- [One large electrolyzer or many small blocks on wind power?](https://github.com/errajat060/electrolyzer-blocks-wind-following)
- [How does a PEM electrolyzer behave, from the cell to the plant?](https://github.com/errajat060/pem-electrolyzer-model)
- [Can the waste heat of an electrolyzer warm homes?](https://github.com/errajat060/electrolyzer-waste-heat-district-energy)
- [Can the heat of a methanol reactor make all the steam for a hot electrolyzer?](https://github.com/errajat060/methanol-heat-for-electrolyzer)
- [All my projects](https://github.com/errajat060/energy-modelling-projects)
<!-- /related -->

## Questions and thanks

- **A question or a mistake?** [Open an issue](https://github.com/errajat060/alkaline-electrolysis-plant-balance/issues/new) or [write to me from my website](https://errajat060.github.io/energy-modelling-projects/#write).
- **Was it useful?** A star helps other people find it. You can cite a number with a link at any time. Please [ask me](LICENSE-CONTENT.md) before you reuse a figure, a text or the results. If you use the code, please cite it: GitHub shows "Cite this repository" on the right.

## Licence

Code: [MIT licence](LICENSE). Texts, figures and results: © Rajat Kumar, please [ask me first](LICENSE-CONTENT.md).

<!-- licences -->
<details>
<summary>All licences used here, with links</summary>

| What | Licence |
|---|---|
| My program code | [MIT](LICENSE) |
| My texts, figures, papers and results | © Rajat Kumar, [ask me first](LICENSE-CONTENT.md) |
| Python | [PSF licence](https://github.com/python/cpython/blob/main/LICENSE) |
| NumPy | [BSD 3-Clause](https://github.com/numpy/numpy/blob/main/LICENSE.txt) |
| SciPy | [BSD 3-Clause](https://github.com/scipy/scipy/blob/main/LICENSE.txt) |
| pandas | [BSD 3-Clause](https://github.com/pandas-dev/pandas/blob/main/LICENSE) |
| Matplotlib | [Matplotlib licence](https://github.com/matplotlib/matplotlib/blob/main/LICENSE/LICENSE) |
| pytest | [MIT](https://github.com/pytest-dev/pytest/blob/main/LICENSE) |
| Pillow | [MIT-CMU](https://github.com/python-pillow/Pillow/blob/main/LICENSE) |
| openpyxl | [MIT](https://pypi.org/project/openpyxl/) |
| JupyterLab | [BSD 3-Clause](https://github.com/jupyterlab/jupyterlab/blob/main/LICENSE) |
| ipywidgets | [BSD 3-Clause](https://github.com/jupyter-widgets/ipywidgets/blob/main/LICENSE) |

GAMS and MATLAB are commercial and not part of this repository. You need your own licence to run them.

</details>
<!-- /licences -->
