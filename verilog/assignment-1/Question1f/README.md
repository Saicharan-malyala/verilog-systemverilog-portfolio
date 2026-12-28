# 4-Bit Comparator (Dataflow)

## Problem Statement
Design and verify a 4-bit magnitude comparator using dataflow modeling.

## Approach & Key Concepts
Relational operators (`>`, `<`, `==`) in continuous `assign` statements.

## Code Summary
Compares 4-bit `A` and `B` and drives 1-bit outputs `GT`, `LT`, and `EQ`.

## How to Run
Compile and simulate `codes/design.v` and `codes/testbench.v` using Vivado Simulator or Icarus Verilog (`iverilog -o sim codes/design.v codes/testbench.v && vvp sim`).

## Waveform
![Waveform](waveform.png)

The waveform shows test cases `(5,3)`, `(2,9)`, `(7,7)`, `(15,0)`, and `(0,15)` with the corresponding `GT`, `LT`, `EQ` flags.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **4-Bit Comparator (Dataflow)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **4-Bit Comparator (Dataflow)** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
