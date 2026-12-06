# Sequence Detector – 1101 (Mealy Model – Overlapping)

## Problem Statement
Design a Mealy FSM in Verilog HDL to detect the input sequence `1101` with overlapping enabled.

## Approach and Key Concepts
- 4-state Mealy FSM (`s0`..`s3`) with synchronous reset.
- Output `y = (st == s3 && x == 1'b1)` depends on both current state and input `x`.
- Overlapping transition from `s3`: `x=1` goes to `s1`.

## Code Summary
- [`codes/design.v`](codes/design.v) (`mealy1`): 4-state overlapping Mealy detector for `1101`.
- [`codes/testbench.v`](codes/testbench.v) (`tb_mealy`): Shifts `1101101101110` MSB-first into `x`.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v && vvp sim
```

## Waveform
![Waveform](waveform.png)

- `y` pulses high immediately when `st == s3` and `x == 1`, showing three overlapping detections of `1101` one clock cycle earlier than the Moore model.
