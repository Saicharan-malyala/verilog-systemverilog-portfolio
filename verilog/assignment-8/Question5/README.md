# Sequence Detector – 101 (Moore Model – Non-Overlapping)

## Problem Statement
Design a Moore FSM in Verilog HDL to detect the input sequence `101` without overlapping, restarting detection from the beginning after each match.

## Approach and Key Concepts
- 4-state Moore FSM (`S0`..`S3`) with asynchronous reset.
- Non-overlapping transition from `S3`: `x=0` returns to `S0` (instead of `S2`), and `x=1` goes to `S1`.
- Output `y` depends solely on `state == S3`.

## Code Summary
- [`codes/design.v`](codes/design.v) (`seq101_moore_non`): Detects `101` without reusing trailing bits.
- [`codes/testbench.v`](codes/testbench.v) (`seq101_moore_non_tb`): Applies the bit stream `1010110100101101010011101` and monitors `rst`, `x`, `y`.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v && vvp sim
```

## Waveform
![Waveform](waveform.png)

- `y` goes high for one clock cycle upon each non-overlapping `101` match in the input stream, ignoring overlapping `101`s that share a bit with the previous match.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Sequence Detector – 101 (Moore Model – Non-Overlapping)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing state transitions and output assertions for **Sequence Detector – 101 (Moore Model – Non-Overlapping)** on the Vivado waveform confirms accurate state encoding, reset initialization, and overlapping/non-overlapping detection timing.
- **Next test case to add:** Add a back-to-back overlapping bit-stream test case and an unexpected mid-sequence reset check.
