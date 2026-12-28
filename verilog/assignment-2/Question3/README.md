# Question 3: Half Adder (Behavioural Modeling)

## Problem Statement
Design and simulate a 1-bit half adder using behavioural modeling in Verilog HDL.

## Approach & Key Concepts
- **Behavioural Modeling:** Uses an `always @(*)` block to compute `sum` and `carry` combinational outputs.
- **Arithmetic Logic:** `sum` is the XOR of `a` and `b`; `carry` is the AND of `a` and `b`.

## How the Code Works
The `half_adder` module takes two 1-bit inputs (`a`, `b`) and produces `sum = a ^ b` and `carry = a & b`. The testbench applies all four input combinations (`00`, `01`, `10`, `11`) every 10 ns.

## How to Run
```bash
iverilog -o sim.vvp codes/design.v codes/testbench.v
vvp sim.vvp
```
*(Or open in Vivado, add `codes/design.v` and `codes/testbench.v`, and run Behavioral Simulation.)*

## Waveform
![Waveform](waveform.png)

The waveform shows `sum = 1, carry = 0` for `01` (10–20 ns) and `10` (20–30 ns), `sum = 0, carry = 1` for `11` (30–40 ns), and `0, 0` for `00` (0–10 ns).

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 3: Half Adder (Behavioural Modeling)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Question 3: Half Adder (Behavioural Modeling)** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
