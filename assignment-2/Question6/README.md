# Question 6: 4:1 Multiplexer (Behavioural Modeling)

## Problem Statement
Design and simulate a 4:1 multiplexer using behavioural modeling in Verilog HDL.

## Approach & Key Concepts
- **Behavioural Modeling:** Uses an `always @(*)` block with a `case (sel)` statement.
- **Multi-way Selection:** Routes one of four 1-bit inputs (`i0`–`i3`) to `y` based on the 2-bit `sel` signal.

## How the Code Works
The `mux4to1` module evaluates `sel[1:0]` inside a `case` statement and assigns `y` to `i0`, `i1`, `i2`, or `i3` (defaulting to `1'bx`). The testbench applies two complementary 4-bit data patterns (`1010` and `0101`) while sweeping `sel` from `00` to `11`.

## How to Run
```bash
iverilog -o sim.vvp codes/design.v codes/testbench.v
vvp sim.vvp
```
*(Or open in Vivado, add `codes/design.v` and `codes/testbench.v`, and run Behavioral Simulation.)*

## Waveform
![Waveform](waveform.png)

From 0 to 40 ns (`i3i2i1i0 = 1010`), `y` outputs `0, 1, 0, 1` as `sel` sweeps `0..3`. From 40 to 80 ns (`i3i2i1i0 = 0101`), `y` outputs `1, 0, 1, 0`.
