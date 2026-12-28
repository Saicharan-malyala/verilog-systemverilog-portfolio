# 1:4 Demultiplexer (Dataflow)

## Problem Statement
Design and verify a 1:4 demultiplexer using Verilog dataflow modeling.

## Approach & Key Concepts
Conditional operator and left-shift (`4'b0001 << S`) to route 1-bit input `D` to one of four outputs `Y[3:0]`.

## Code Summary
When `D` is 1, `Y` has a single high bit at index `S`; when `D` is 0, `Y` is `4'b0000`.

## How to Run
Compile and simulate `codes/design.v` and `codes/testbench.v` using Vivado Simulator or Icarus Verilog (`iverilog -o sim codes/design.v codes/testbench.v && vvp sim`).

## Waveform
![Waveform](waveform.png)

The waveform shows `D` toggling between 0 and 1 while `S` cycles `00` to `11`, shifting the active bit across `Y[3:0]`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **1:4 Demultiplexer (Dataflow)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **1:4 Demultiplexer (Dataflow)** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
