# Question 2: 2:1 Multiplexer (Gate-Level Modeling)

## Problem Statement
Design a 2:1 multiplexer using gate-level modeling in Verilog HDL.

## Approach & Key Concepts
- **Gate-Level Modeling:** Implements $y = (i_0 \cdot \overline{\text{sel}}) + (i_1 \cdot \text{sel})$ using `not`, `and`, and `or` primitives.
- **Internal Wires:** Uses `sel_n`, `w0`, and `w1` to connect the gate stages.

## How the Code Works
`g1` inverts `sel` to `sel_n`. `g2` ANDs `i0` with `sel_n` into `w0`, `g3` ANDs `i1` with `sel` into `w1`, and `g4` ORs `w0` and `w1` to produce `y`. The testbench tests all 8 combinations of `{sel, i1, i0}` at 10 ns intervals.

## How to Run
```bash
iverilog -o sim.vvp codes/design.v codes/testbench.v
vvp sim.vvp
```
*(Or open in Vivado, add `codes/design.v` and `codes/testbench.v`, and run Behavioral Simulation.)*

## Waveform
![Waveform](waveform.png)

From 0 to 40 ns (`sel = 0`), `y` follows `i0`. From 40 to 80 ns (`sel = 1`), `y` follows `i1`.
