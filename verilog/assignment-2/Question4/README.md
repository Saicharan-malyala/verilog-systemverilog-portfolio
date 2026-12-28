# Question 4: Full Adder (Behavioural Modeling)

## Problem Statement
Design and simulate a 1-bit full adder using behavioural modeling in Verilog HDL.

## Approach & Key Concepts
- **Behavioural Modeling:** Uses an `always @(*)` block to compute `sum` and `cout` from three 1-bit inputs (`a`, `b`, `cin`).
- **Boolean Equations:** `sum = a ^ b ^ cin` and `cout = (a & b) | (b & cin) | (a & cin)`.

## How the Code Works
The `full_adder` module adds three 1-bit inputs (`a`, `b`, `cin`) and outputs `sum` and `cout`. The testbench steps through all 8 combinations of `{a, b, cin}` at 10 ns intervals.

## How to Run
```bash
iverilog -o sim.vvp codes/design.v codes/testbench.v
vvp sim.vvp
```
*(Or open in Vivado, add `codes/design.v` and `codes/testbench.v`, and run Behavioral Simulation.)*

## Waveform
![Waveform](waveform.png)

The waveform verifies all 8 input combinations from 0 to 80 ns: `sum` is high when an odd number of inputs are `1`, and `cout` is high when at least two inputs are `1`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 4: Full Adder (Behavioural Modeling)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Question 4: Full Adder (Behavioural Modeling)** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
