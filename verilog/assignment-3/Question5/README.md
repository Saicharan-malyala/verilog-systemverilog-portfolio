# Question 5: 2-to-4 Decoder (Dataflow Modeling)

## Problem Statement
Design a 2-to-4 decoder using dataflow modeling in Verilog HDL.

## Approach & Key Concepts
- **Dataflow Modeling:** Uses four continuous `assign` statements implementing the minterm equations for a 2-to-4 decoder.
- **One-Hot Decoding:** Exactly one of `y0`, `y1`, `y2`, `y3` is high for each `{a1, a0}` input.

## How the Code Works
The `decoder2to4` module computes `y0 = ~a1 & ~a0`, `y1 = ~a1 & a0`, `y2 = a1 & ~a0`, and `y3 = a1 & a0`. The testbench steps `{a1, a0}` through `00`, `01`, `10`, and `11` at 10 ns intervals.

## How to Run
```bash
iverilog -o sim.vvp codes/design.v codes/testbench.v
vvp sim.vvp
```
*(Or open in Vivado, add `codes/design.v` and `codes/testbench.v`, and run Behavioral Simulation.)*

## Waveform
![Waveform](waveform.png)

As `{a1, a0}` steps through `00` (0–10 ns), `01` (10–20 ns), `10` (20–30 ns), and `11` (30–40 ns), `y0`, `y1`, `y2`, and `y3` assert sequentially one at a time.
