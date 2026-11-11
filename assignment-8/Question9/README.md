# Sequence Detector – 1101 (Mealy Model – Non-Overlapping)

## Problem Statement
Design a Mealy FSM in Verilog HDL to detect the input sequence `1101` without overlapping.

## Approach and Key Concepts
- 4-state Mealy FSM (`s0`..`s3`) with synchronous reset.
- Non-overlapping transition from `s3`: both `x=1` and `x=0` return to `s0`.
- Output `y = (st == s3 && x == 1'b1)`.

## Code Summary
- [`codes/design.v`](codes/design.v) (`melay2`): 4-state non-overlapping Mealy detector for `1101`.
- [`codes/testbench.v`](codes/testbench.v) (`melay_tb`): Shifts `1101101101110` MSB-first into `x`.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v && vvp sim
```

## Waveform
![Waveform](waveform.png)

- `y` pulses high twice on `1101101101110`, confirming non-overlapping detection.
