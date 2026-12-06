# Sequence Detector – 1101 (Moore Model – Non-Overlapping)

## Problem Statement
Design a Moore FSM in Verilog HDL to detect the input sequence `1101` without overlapping.

## Approach and Key Concepts
- 5-state Moore FSM (`s0`..`s4`) with synchronous reset.
- Non-overlapping transition from `s4`: `x=1` goes to `s1` (not `s2`), `x=0` goes to `s0`.
- Output `y = (st == s4)`.

## Code Summary
- [`codes/design.v`](codes/design.v) (`moore4`): 5-state non-overlapping Moore detector for `1101`.
- [`codes/testbench.v`](codes/testbench.v) (`tb_moore4`): Shifts `1101101101110` MSB-first into `x`.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v && vvp sim
```

## Waveform
![Waveform](waveform.png)

- `y` asserts high twice (instead of three times as in the overlapping case) because the trailing `1` of the first `1101` is not reused.
