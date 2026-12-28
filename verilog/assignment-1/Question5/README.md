# Logical Equality (==) vs Case Equality (===)

## Problem Statement
Compare two 4-bit inputs using `==` and `===`, including inputs with unknown (`x`) bits.

## Approach & Key Concepts
Comparison of logical equality `==` (returns `x` on unknown bits) vs case equality `===` (exact 4-state match).

## Code Summary
`EQ_Logical` evaluates `A == B` while `EQ_Case` evaluates `A === B`.

## How to Run
Compile and simulate `codes/design.v` and `codes/testbench.v` using Vivado Simulator or Icarus Verilog (`iverilog -o sim codes/design.v codes/testbench.v && vvp sim`).

## Waveform
![Waveform](waveform.png)

When `A = 4'b10x1` and `B = 4'b10x1`, `EQ_Logical` is `x` whereas `EQ_Case` is `1`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Logical Equality (==) vs Case Equality (===)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Logical Equality (==) vs Case Equality (===)** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
