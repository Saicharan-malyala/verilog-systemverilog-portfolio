# Sequence Detector – "1331" (Mealy FSM, Gray Code, Non-Overlapping)

## Problem Statement
Implement and simulate a `"1331"` sequence detector without sequence overlap using a Mealy FSM with Gray-code state encoding, where a new 2-bit input `din` is available each clock cycle.

## Approach and Key Concepts
- Gray-code state encoding: `S0=2'b00`, `S1=2'b01`, `S2=2'b11`, `S3=2'b10`.
- Non-overlapping Mealy FSM: `detect = (state == S3 && din == 2'd1)`, and `S3` transitions back to `S0` on `din == 2'd1`.
- Asynchronous active-high reset.

## Code Summary
- [`codes/design.v`](codes/design.v) (`seq1331_mealy`): Gray-coded Mealy FSM detecting `1 -> 3 -> 3 -> 1`.
- [`codes/testbench.v`](codes/testbench.v) (`seq1331_mealy_tb`): Streams a 31-symbol 2-bit pattern into `din`.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v && vvp sim
```

## Waveform
![Waveform](waveform.png)

- `detect` pulses high for one clock cycle whenever `din[1:0]` completes `1, 3, 3, 1` without overlap.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Sequence Detector – "1331" (Mealy FSM, Gray Code, Non-Overlapping)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing state transitions and output assertions for **Sequence Detector – "1331" (Mealy FSM, Gray Code, Non-Overlapping)** on the Vivado waveform confirms accurate state encoding, reset initialization, and overlapping/non-overlapping detection timing.
- **Next test case to add:** Add a back-to-back overlapping bit-stream test case and an unexpected mid-sequence reset check.
