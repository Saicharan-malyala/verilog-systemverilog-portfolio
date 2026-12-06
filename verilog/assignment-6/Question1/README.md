# Question 1: D Flip-Flop with Asynchronous Reset

## Problem Statement
Design a positive-edge-triggered D flip-flop with an active-high asynchronous reset, and verify that the output resets immediately when `reset` is asserted regardless of the clock.

## Approach & Key Concepts
- **Behavioral Modeling**: Uses an `always` block sensitive to `posedge clk` and `negedge reset` (note: `if (reset)` inside checks active-high `reset`).
- **Non-blocking Assignment (`<=`)**: Standard practice for sequential elements to avoid race conditions.

## How the Code Works
- `d_asynch` samples `d` on the rising edge of `clk` when `reset` is `0`.
- When `reset` is `1`, `q` is driven to `1'b0`.
- `tb_dasynch` generates a 10 ns period clock (`#5 clk = ~clk`) and drives `reset` and `d` across four 5 ns intervals.

## How to Run
```bash
iverilog -o sim.out codes/design.v codes/testbench.v
vvp sim.out
```
*(Or simulate in Vivado using `codes/design.v` and `codes/testbench.v`.)*

## Waveform
![Waveform](waveform.png)

- From `0 ns` to `5 ns`, `reset` is `1` and `q` is uninitialized (`x`, shown in red) until the first `posedge clk` at `5 ns` because the sensitivity list uses `negedge reset` while `reset` starts at `1`.
- At `5 ns`, `reset` drops to `0`, `d` becomes `1`, and `q` updates to `1` on the rising clock edge, remaining `1` through `20 ns`.
