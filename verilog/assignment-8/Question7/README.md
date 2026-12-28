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

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Sequence Detector – 1101 (Moore Model – Non-Overlapping)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing state transitions and output assertions for **Sequence Detector – 1101 (Moore Model – Non-Overlapping)** on the Vivado waveform confirms accurate state encoding, reset initialization, and overlapping/non-overlapping detection timing.
- **Next test case to add:** Add a back-to-back overlapping bit-stream test case and an unexpected mid-sequence reset check.
