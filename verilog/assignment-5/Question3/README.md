# Question 3: 2-Input OR Gate (Switch-Level)

## Problem Statement
Design and simulate a 2-input CMOS OR gate using switch-level modeling (`pmos` and `nmos` primitives) in Verilog HDL and verify all input combinations.

## Approach and Key Concepts
- **NOR + Inverter**: Standard CMOS implements a 2-input NOR stage (`p1`, `p2` in series; `n1`, `n2` in parallel) driving `nor_out`, followed by a CMOS inverter (`p3`, `n3`) to produce `y = a | b`.

## How the Code Works
- `or_gate` computes `nor_out = ~(a | b)` and inverts it to `y`.
- `or_gate_tb` tests `00`, `01`, `10`, and `11` at `10 ns` intervals.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v
vvp sim
```

## Waveform
![Waveform](waveform.png)

- `0–10 ns` (`ab = 00`): `y = 0`.
- `10–40 ns` (`ab = 01, 10, 11`): `y = 1`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 3: 2-Input OR Gate (Switch-Level)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Question 3: 2-Input OR Gate (Switch-Level)** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
