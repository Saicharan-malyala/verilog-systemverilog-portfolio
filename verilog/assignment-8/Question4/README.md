# Sequence Detector – 101 (Moore Model – Overlapping)

## Problem Statement
Design a Moore FSM in Verilog HDL to detect the input sequence `101` with overlapping enabled, so the final `1` of a detected sequence can serve as the first `1` of the next sequence.

## Approach and Key Concepts
- 4-state Moore FSM (`s0`, `s1`, `s2`, `s3`) with 3-block style (state register, next-state combinational logic, output combinational logic).
- Asynchronous active-high reset (`posedge clk or posedge rst`).
- Overlapping transition from `s3` (detected `101`): `x=0` goes to `s2` (`10`), `x=1` goes to `s1` (`1`).

## Code Summary
- [`codes/design.v`](codes/design.v) (`moore1`): Outputs `y = 1` only in state `s3`.
- [`codes/testbench.v`](codes/testbench.v) (`moore1_tb`): Drives a 10 ns clock and a serial bit stream on `x` after an initial 12 ns reset.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v && vvp sim
```

## Waveform
![Waveform](waveform.png)

- `y` pulses high for one clock cycle whenever `101` is completed on `x`, including overlapping `10101` sequences.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Sequence Detector – 101 (Moore Model – Overlapping)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing state transitions and output assertions for **Sequence Detector – 101 (Moore Model – Overlapping)** on the Vivado waveform confirms accurate state encoding, reset initialization, and overlapping/non-overlapping detection timing.
- **Next test case to add:** Add a back-to-back overlapping bit-stream test case and an unexpected mid-sequence reset check.
