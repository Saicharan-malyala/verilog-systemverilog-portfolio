# 4-Bit Relational Comparator (>, <, ==)

## Problem Statement
Compare two 4-bit inputs using `>`, `<`, and `==` and output 1-bit signals.

## Approach & Key Concepts
Relational operators in continuous `assign` statements.

## Code Summary
Outputs `GT`, `LT`, and `EQ` indicate whether `A > B`, `A < B`, or `A == B`.

## How to Run
Compile and simulate `codes/design.v` and `codes/testbench.v` using Vivado Simulator or Icarus Verilog (`iverilog -o sim codes/design.v codes/testbench.v && vvp sim`).

## Waveform
![Waveform](waveform.png)

The waveform tests `(5,3)`, `(2,9)`, `(7,7)`, `(15,0)`, `(0,15)`, and `(0,0)` with `GT`, `LT`, `EQ` updating accordingly.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **4-Bit Relational Comparator (>, <, ==)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **4-Bit Relational Comparator (>, <, ==)** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
