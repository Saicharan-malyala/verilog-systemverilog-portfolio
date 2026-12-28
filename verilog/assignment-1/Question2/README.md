# 4-Bit Adder (Dataflow)

## Problem Statement
Design and simulate a 4-bit adder with carry-in and carry-out.

## Approach & Key Concepts
Concatenation `{Cout, Sum} = A + B + Cin` in a continuous `assign` statement.

## Code Summary
Adds two 4-bit inputs `A`, `B` and 1-bit `Cin` to produce 4-bit `Sum` and 1-bit `Cout`.

## How to Run
Compile and simulate `codes/design.v` and `codes/testbench.v` using Vivado Simulator or Icarus Verilog (`iverilog -o sim codes/design.v codes/testbench.v && vvp sim`).

## Waveform
![Waveform](waveform.png)

The waveform shows additions including overflow cases (`15+1+0` and `15+15+1`) where `Cout` asserts.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **4-Bit Adder (Dataflow)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **4-Bit Adder (Dataflow)** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
