# Question 9: T Flip-Flop

## Problem Statement
Design and simulate a positive-edge-triggered T (Toggle) flip-flop using behavioural modeling in Verilog HDL.

## Approach and Key Concepts
- **Sequential Behavioural Modeling**: Uses `always @(posedge clk)` with an `if-else` statement and non-blocking assignments (`<=`).
- **Toggle Behaviour**: When `t == 1'b1`, `q` toggles (`q <= ~q`); when `t == 1'b0`, `q` holds its state (`q <= q`).

## How the Code Works
- `t_ff` initializes `q = 1'b0` and checks `t` on each rising clock edge.
- `t_ff_tb` generates a `10 ns` period clock and alternates `t` between `0` and `1` over `60 ns`.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v
vvp sim
```

## Waveform
![Waveform](waveform.png)

- `5 ns`: `t = 0` -> `q` holds `0`.
- `15 ns`: `t = 1` -> `q` toggles `0 -> 1`.
- `25 ns`: `t = 1` -> `q` toggles `1 -> 0`.
- `35 ns`: `t = 0` -> `q` holds `0`.
- `45 ns`: `t = 1` -> `q` toggles `0 -> 1`.
- `55 ns`: `t = 0` -> `q` holds `1`.
