# Question 8: D Flip-Flop

## Problem Statement
Design and simulate a positive-edge-triggered D flip-flop using behavioural modeling in Verilog HDL.

## Approach and Key Concepts
- **Sequential Behavioural Modeling**: Uses `always @(posedge clk)` with non-blocking assignment `q <= d`.
- **Data Latching**: Captures the value of `d` only at the rising edge of `clk` and holds it until the next rising edge.

## How the Code Works
- `d_ff` initializes `q = 1'b0` and samples `d` on `posedge clk`.
- `d_ff_tb` generates a `10 ns` period clock and drives a sequence of `d` values (`0, 1, 1, 0, 1, 0, 0`).

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v
vvp sim
```

## Waveform
![Waveform](waveform.png)

- `q` tracks `d` at each rising edge of `clk` (`5, 15, 25, 35, 45, 55, 65 ns`), remaining constant between rising edges.
