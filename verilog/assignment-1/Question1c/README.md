# All Basic Logic Gates (Dataflow)

## Problem Statement
Design and verify AND, OR, NOT, NAND, NOR, XOR, and XNOR gates using dataflow modeling.

## Approach & Key Concepts
Continuous `assign` statements with bitwise operators (`&`, `|`, `~`, `^`).

## Code Summary
The `logic_gates` module computes all seven gate outputs simultaneously from inputs `A` and `B`.

## How to Run
Compile and simulate `codes/design.v` and `codes/testbench.v` using Vivado Simulator or Icarus Verilog (`iverilog -o sim codes/design.v codes/testbench.v && vvp sim`).

## Waveform
![Waveform](waveform.png)

The waveform steps `{A, B}` through `00, 01, 10, 11` and displays the corresponding truth-table outputs.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **All Basic Logic Gates (Dataflow)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **All Basic Logic Gates (Dataflow)** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
