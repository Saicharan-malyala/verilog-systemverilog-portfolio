# Question 1: Basic Logic Gates (Behavioural Modeling)

## Problem Statement
Design and simulate the seven basic logic gates (AND, OR, NOT, NAND, NOR, XOR, and XNOR) using behavioural modeling in Verilog HDL.

## Approach & Key Concepts
- **Behavioural Modeling:** Uses an `always @(*)` combinational procedural block to compute all gate outputs whenever inputs `a` or `b` change.
- **Bitwise Operators:** Uses `&`, `|`, `~`, and `^` to express the Boolean operations.

## How the Code Works
The `gates_beh` module takes two 1-bit inputs (`a`, `b`) and drives seven 1-bit `reg` outputs (`and_out`, `or_out`, `not_out`, `nand_out`, `nor_out`, `xor_out`, `xnor_out`). Inside `always @(*)`, each output is assigned its corresponding logical operation (`not_out` inverts `a`). The testbench cycles through all four 2-bit input combinations (`00`, `01`, `10`, `11`) at 10 ns intervals.

## How to Run
```bash
iverilog -o sim.vvp codes/design.v codes/testbench.v
vvp sim.vvp
```
*(Or open in Vivado, add `codes/design.v` and `codes/testbench.v`, and run Behavioral Simulation.)*

## Waveform
![Waveform](waveform.png)

The waveform displays inputs `a` and `b` stepping through `00` (0–10 ns), `01` (10–20 ns), `10` (20–30 ns), and `11` (30–40 ns), with all seven gate outputs (`and_out`, `or_out`, `not_out`, `nand_out`, `nor_out`, `xor_out`, `xnor_out`) updating immediately to match their truth tables.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 1: Basic Logic Gates (Behavioural Modeling)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Question 1: Basic Logic Gates (Behavioural Modeling)** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
