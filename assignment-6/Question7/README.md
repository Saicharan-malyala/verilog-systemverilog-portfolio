# Question 7: JK Latch

## Problem Statement
Design a JK latch with `j`, `k`, and `en` (Enable) inputs, and verify Hold, Set, Reset, and Toggle operations.

## Approach & Key Concepts
- **Gated JK Latch**: `always @(en or j or k)` evaluates `{j, k}` only when `en == 1`.
- **Operations**: `2'b00` (Hold), `2'b01` (Reset), `2'b10` (Set), `2'b11` (Toggle).

## How the Code Works
- When `en = 1`, `q` updates according to `{j, k}`.
- When `en = 0`, `q` retains its previous state.

## How to Run
```bash
iverilog -o sim.out codes/design.v codes/testbench.v
vvp sim.out
```
*(Or simulate in Vivado using `codes/design.v` and `codes/testbench.v`.)*

## Waveform
![Waveform](waveform.png)

- At `0 ns`, `en = 1, j = 0, k = 1` resets `q` to `0`; at `10 ns` (`00`), `q` holds `0`.
- At `20 ns`, `j = 1, k = 0` sets `q` to `1`; at `40 ns`, `j = 1, k = 1` toggles `q` to `0`.
- From `50 ns` to `70 ns`, `en = 0` keeps `q` at `0`; at `70 ns` (`en = 1, j = 1, k = 1`), `q` toggles back to `1`.
