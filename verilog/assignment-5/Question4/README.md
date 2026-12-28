# Question 4: 2-Input XOR Gate (Switch-Level)

## Problem Statement
Design and simulate a 2-input CMOS XOR gate using switch-level modeling (`pmos` and `nmos` primitives) in Verilog HDL and verify all input combinations.

## Approach and Key Concepts
- **Input Inversion**: Two CMOS inverters (`pi1`/`ni1` and `pi2`/`ni2`) generate `a_n` and `b_n`.
- **Complementary CMOS XOR**: Pull-up network (`p1`–`p4`) pulls `y` high when `a != b`; pull-down network (`n1`–`n4`) pulls `y` low when `a == b`.

## How the Code Works
- `xor_gate` computes `y = a ^ b` using 12 transistors (4 for input inverters, 4 PMOS pull-up, 4 NMOS pull-down).
- `xor_gate_tb` tests `00`, `01`, `10`, and `11` at `10 ns` intervals.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v
vvp sim
```

## Waveform
![Waveform](waveform.png)

- `0–10 ns` (`ab = 00`) and `30–40 ns` (`ab = 11`): `y = 0`.
- `10–20 ns` (`ab = 01`) and `20–30 ns` (`ab = 10`): `y = 1`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 4: 2-Input XOR Gate (Switch-Level)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Question 4: 2-Input XOR Gate (Switch-Level)** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
