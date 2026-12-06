# Sequence Detector – 1101 (Moore Model – Overlapping)

## Problem Statement
Design a Moore FSM in Verilog HDL to detect the input sequence `1101` with overlapping enabled.

## Approach and Key Concepts
- 5-state Moore FSM (`s0`..`s4`) with synchronous reset.
- Overlapping transition from `s4` (detected `1101`): `x=1` transitions to `s2` (`11`), `x=0` transitions to `s0`.
- Output `y = (st == s4)`.

## Code Summary
- [`codes/design.v`](codes/design.v) (`moore3`): 5-state overlapping Moore detector for `1101`.
- [`codes/testbench.v`](codes/testbench.v) (`tb_moore3`): Shifts the 13-bit pattern `1101101101110` MSB-first into `x`.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v && vvp sim
```

## Waveform
![Waveform](waveform.png)

- `y` asserts high for one clock cycle for each overlapping occurrence of `1101` in `1101101101110` (three detections).
