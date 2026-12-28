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

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Sequence Detector – 1101 (Moore Model – Overlapping)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing state transitions and output assertions for **Sequence Detector – 1101 (Moore Model – Overlapping)** on the Vivado waveform confirms accurate state encoding, reset initialization, and overlapping/non-overlapping detection timing.
- **Next test case to add:** Add a back-to-back overlapping bit-stream test case and an unexpected mid-sequence reset check.
