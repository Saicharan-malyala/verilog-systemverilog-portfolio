# Question 1: Basic Logic Gates (Gate-Level Modeling)

## Problem Statement
Implement AND, OR, NOT, NAND, NOR, XOR, and XNOR gates using Verilog gate primitives.

## Approach & Key Concepts
- **Gate-Level Modeling:** Instantiates built-in Verilog gate primitives (`and`, `or`, `not`, `nand`, `nor`, `xor`, `xnor`) directly.
- **Structural Netlist:** Connects inputs `a` and `b` to each primitive's output wire (`y_not` inverts `a`).

## How the Code Works
The `gates` module instantiates seven gate primitives (`g1`–`g7`) driving `y_and`, `y_or`, `y_not`, `y_nand`, `y_nor`, `y_xor`, and `y_xnor`. The testbench applies all four 2-bit input combinations (`00`, `01`, `10`, `11`) at 10 ns intervals.

## How to Run
```bash
iverilog -o sim.vvp codes/design.v codes/testbench.v
vvp sim.vvp
```
*(Or open in Vivado, add `codes/design.v` and `codes/testbench.v`, and run Behavioral Simulation.)*

## Waveform
![Waveform](waveform.png)

The waveform shows `a` and `b` stepping through `00`, `01`, `10`, and `11` from 0 to 40 ns, with all seven gate outputs matching their respective truth tables.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 1: Basic Logic Gates (Gate-Level Modeling)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Question 1: Basic Logic Gates (Gate-Level Modeling)** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
