# Full Adder and Full Subtractor (Dataflow)

## Problem Statement
Design and verify a full adder and a full subtractor using dataflow modeling.

## Approach & Key Concepts
3-input XOR for `Sum`/`Difference` and combinational boolean expressions for `Cout` and `Bout`.

## Code Summary
Both `full_adder` and `full_subtractor` are tested across all 8 combinations of `A`, `B`, and `Cin`/`Bin`.

## How to Run
Compile and simulate `codes/design.v` and `codes/testbench.v` using Vivado Simulator or Icarus Verilog (`iverilog -o sim codes/design.v codes/testbench.v && vvp sim`).

## Waveform
![Waveform](waveform.png)

The waveform shows all 8 input combinations and the resulting `Sum`, `Cout`, `Difference`, and `Bout` signals.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Full Adder and Full Subtractor (Dataflow)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Full Adder and Full Subtractor (Dataflow)** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
