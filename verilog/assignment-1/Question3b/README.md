# 64:1 Multiplexer using 8:1 Multiplexers

## Problem Statement
Design and simulate a 64:1 multiplexer built from nine 8:1 multiplexers.

## Approach & Key Concepts
Two-level hierarchy: eight `mux8_unit` instances driven by `S[2:0]` feed a final `mux8_unit` driven by `S[5:3]`.

## Code Summary
Each of the 8 first-stage 8:1 MUXes selects 1 bit from an 8-bit slice of `D`, and `m8` selects the final output `Y`.

## How to Run
Compile and simulate `codes/design.v` and `codes/testbench.v` using Vivado Simulator or Icarus Verilog (`iverilog -o sim codes/design.v codes/testbench.v && vvp sim`).

## Waveform
![Waveform](waveform.png)

The waveform sweeps `S` from `0` to `63` with `D = 64'hA5A5_F0F0_1234_5678`, verifying `Y === D[i]`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **64:1 Multiplexer using 8:1 Multiplexers** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **64:1 Multiplexer using 8:1 Multiplexers** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
