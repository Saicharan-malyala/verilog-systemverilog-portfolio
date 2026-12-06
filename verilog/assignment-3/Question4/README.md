# Question 4: 2:1 Multiplexer (Dataflow Modeling)

## Problem Statement
Design a 2:1 multiplexer using dataflow modeling in Verilog HDL.

## Approach & Key Concepts
- **Dataflow Modeling:** Uses a continuous `assign` statement with the ternary conditional operator (`?:`).
- **Concise Selection:** `assign y = sel ? i1 : i0;`.

## How the Code Works
The `mux2to1` module continuously selects `i1` when `sel` is `1` and `i0` when `sel` is `0`. The testbench sweeps all 8 combinations of `{sel, i1, i0}` at 10 ns intervals.

## How to Run
```bash
iverilog -o sim.vvp codes/design.v codes/testbench.v
vvp sim.vvp
```
*(Or open in Vivado, add `codes/design.v` and `codes/testbench.v`, and run Behavioral Simulation.)*

## Waveform
![Waveform](waveform.png)

From 0 to 40 ns (`sel = 0`), `y` follows `i0`. From 40 to 80 ns (`sel = 1`), `y` follows `i1`.
