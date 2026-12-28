# Sequence Detector – "CDAC" (Moore FSM, One-Hot, Overlapping)

## Problem Statement
Implement and simulate a `"CDAC"` sequence detector with sequence overlap using a Moore FSM with one-hot state encoding, receiving 8-bit ASCII characters (`C=0x43`, `D=0x44`, `A=0x41`) each clock cycle.

## Approach and Key Concepts
- One-hot state encoding: `S0=5'b00001` through `S4=5'b10000`.
- Overlapping Moore FSM: `detect = state[4]` (high in `S4`); from `S4`, `CH_D` (`0x44`) transitions to `S2` (`CD`) so trailing `C` can start a new `CDAC` sequence.

## Code Summary
- [`codes/design.v`](codes/design.v) (`seq_cdac_moore`): One-hot Moore FSM detecting `0x43 -> 0x44 -> 0x41 -> 0x43`.
- [`codes/testbench.v`](codes/testbench.v) (`seq_cdac_moore_tb`): Feeds a stream of ASCII bytes including overlapping `CDACDAC` sequences.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v && vvp sim
```

## Waveform
![Waveform](waveform.png)

- `detect` asserts high for one clock cycle whenever `din[7:0]` completes `43, 44, 41, 43` (`CDAC`), including overlapping occurrences.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Sequence Detector – "CDAC" (Moore FSM, One-Hot, Overlapping)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing state transitions and output assertions for **Sequence Detector – "CDAC" (Moore FSM, One-Hot, Overlapping)** on the Vivado waveform confirms accurate state encoding, reset initialization, and overlapping/non-overlapping detection timing.
- **Next test case to add:** Add a back-to-back overlapping bit-stream test case and an unexpected mid-sequence reset check.
