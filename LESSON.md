# Lesson: Follow the electricity through an electrolyzer

By Rajat Kumar. For readers who know school physics and a little Python. About 20 minutes.

Open a terminal in the folder `python`, start `python` and type the blocks one after the other. The outputs below come from running exactly this code.

**What you will be able to do:** calculate how much electricity a kilogram of hydrogen needs, and say where the rest of the energy goes.

## 1. Electrons make hydrogen

Every hydrogen molecule needs two electrons. The current therefore fixes the hydrogen, and Faraday's constant (96 485 coulomb per mole of electrons) is the exchange rate. By hand: one kilogram is 496 mol, so it needs 2 x 496 x 96 485 = 95.7 million coulomb, or 26 590 ampere-hours.

## 2. Voltage decides the energy

Energy is charge times voltage. At 1.997 V the stack needs 26 590 x 1.997 = 53.1 kWh per kilogram. That is before two further losses: a few electrons take a side path (Faraday efficiency), and the rectifier and pumps need power too.

```python
from model import *

r = plant(2350.0)          # full load, 80 °C
print('cell voltage     ', round(float(r['u']), 3), 'V')
print('Faraday efficiency', round(float(r['eta_f']), 3))
print('electricity      ', round(float(r['sec']), 1), 'kWh per kg')
```

Output:

```text
cell voltage      1.997 V
Faraday efficiency 0.976
electricity       58.9 kWh per kg
```

## 3. The heat balance

The voltage at which a cell neither warms up nor cools down is 1.481 V. Everything above it becomes heat. If this heat is larger than what the stack loses to the room, the plant needs cooling. If it is smaller, the plant needs a heater.

```python
for x in (0.3, 0.53, 1.0):
    print(f'{x:.0%} load: {float(plant(x*2350)["q_cool"])/1000:6.2f} kW to remove')
```

Output:

```text
30% load:  -1.25 kW to remove
53% load:   0.00 kW to remove
100% load:   4.37 kW to remove
```

A negative number means heat is missing.

## 4. Why is the best load in the middle?

Two effects pull in opposite directions. More current means more voltage, which costs energy. Less current means that the side path takes a larger share. The minimum lies where both effects balance.

## Exercise

Change the stack temperature to 60 °C with `plant(2350.0, 60.0)`. Does the electricity demand rise or fall, and what happens to the heat? Explain it with section 3 before you run it.

## Continue

The full story with sources is in the [paper](paper/paper.pdf). To install the programs see the [setup guide](SETUP.md). My code: [MIT licence](LICENSE). My texts, figures and results: © Rajat Kumar, please [ask me first](LICENSE-CONTENT.md).
