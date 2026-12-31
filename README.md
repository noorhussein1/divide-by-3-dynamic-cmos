# Transistor-Level Divide-by-3 Clock Divider with 50% Duty Cycle

A clock divider designed at transistor level in LTspice, including its own clock source, flip-flops and dynamic logic. The work covers cell design, timing characterization, failure analysis and maximum frequency.

Course project (Digital Circuits), Electrical Engineering, Tel Aviv University. Done in a team of two.

## Goal

Divide a clock by 3 while keeping a 50% duty cycle, and find what limits the circuit: clock phase, leakage, keeper size and speed.

## Tools

- LTspice (DC, transient and parametric simulations)
- MOSFET level-1 models, VDD = 3 V, |VT| = 0.4 V, W/L = 10/1 µm

## Building blocks (Part A)

- CMOS inverter and transmission gate
- 5-stage ring oscillator, tuned with load capacitors to about 15 MHz
- Master-slave D flip-flop built from transmission gates
- Dynamic AND gate with a leakage path (320 kΩ) and a PMOS keeper
- 2-input OR gate

## Divider (Part B)

A 3-state counter made of two flip-flops, with the dynamic AND as next-state logic. A third flip-flop delays Q1 by half a clock cycle, and an OR gate combines the two signals to give a 50% output.

## Results

| Parameter | Value |
|---|---|
| Clock frequency (ring oscillator, in the divider) | 14.8 MHz |
| Output frequency | 4.94 MHz |
| Division ratio | 3.000 |
| Output duty cycle | 49.98% |
| Recovery from the unused state (Q1Q0 = 11) | Yes, divides correctly afterwards |
| Shortest working clock period | 16.7 ns (59.9 MHz); fails at 16.6 ns |
| Inverter delay (66 fF load) | 1.81 ns |
| Flip-flop clock-to-Q delay | 1.31 ns with relaxed setup |
| Flip-flop setup time | Captures at 1.2 ns, fails at 1.1 ns |

## Failure analysis

| Change | What happens |
|---|---|
| Dynamic AND clocked by the wrong phase | Output stuck low |
| No keeper | Leakage discharges the dynamic node; output stuck high |
| Keeper too wide (6 µm and above) | Pull-down cannot overpower the keeper; output stuck low |

The keeper must be strong enough to hold the node against leakage and weak enough for the pull-down network to win. In a 290 ns hold test it held the node from 1.3 µm, and the divider worked up to 5.5 µm. The design uses 1.5 µm.

## My role

My project partner and I worked together on all parts: the cell design, the divider, the simulations, and the failure and speed analysis.
