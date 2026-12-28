# Half Adder and Half Subtractor (Dataflow)

## Problem Statement
Design and verify a half adder and a half subtractor using dataflow modeling.

## Approach & Key Concepts
Continuous `assign` statements for `Sum`/`Difference` (`A ^ B`), `Carry` (`A & B`), and `Borrow` (`(~A) & B`).

## Code Summary
Both `half_adder` and `half_subtractor` are instantiated in the testbench and driven across all 4 input combinations.

## How to Run
Compile and simulate `codes/design.v` and `codes/testbench.v` using Vivado Simulator or Icarus Verilog (`iverilog -o sim codes/design.v codes/testbench.v && vvp sim`).

## Waveform
![Waveform](waveform.png)

The waveform verifies `Sum`, `Carry`, `Difference`, and `Borrow` for `{A, B}` from `00` to `11`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Half Adder and Half Subtractor (Dataflow)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Half Adder and Half Subtractor (Dataflow)** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
