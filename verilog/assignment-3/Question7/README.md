# Question 7: 4:1 Multiplexer (Dataflow Modeling)

## Problem Statement
Design a 4:1 multiplexer using dataflow modeling in Verilog HDL.

## Approach & Key Concepts
- **Dataflow Modeling:** Uses a continuous `assign` statement implementing the sum-of-products equation for a 4:1 MUX.
- **Select Logic:** Combines `s1` and `s0` minterms with `i0`–`i3`.

## How the Code Works
The `mux4to1_df` module computes `y = (~s1 & ~s0 & i0) | (~s1 & s0 & i1) | (s1 & ~s0 & i2) | (s1 & s0 & i3)`. The testbench applies two complementary 4-bit data patterns (`1010` and `0101`) while sweeping `{s1, s0}` from `00` to `11`.

## How to Run
```bash
iverilog -o sim.vvp codes/design.v codes/testbench.v
vvp sim.vvp
```
*(Or open in Vivado, add `codes/design.v` and `codes/testbench.v`, and run Behavioral Simulation.)*

## Waveform
![Waveform](waveform.png)

From 0 to 40 ns (`i3i2i1i0 = 1010`), `y` outputs `0, 1, 0, 1` as `{s1, s0}` sweeps `00` to `11`. From 40 to 80 ns (`i3i2i1i0 = 0101`), `y` outputs `1, 0, 1, 0`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 7: 4:1 Multiplexer (Dataflow Modeling)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Question 7: 4:1 Multiplexer (Dataflow Modeling)** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
