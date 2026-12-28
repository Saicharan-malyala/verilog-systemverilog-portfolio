# Question 2: 2-Input NAND Gate (Switch-Level)

## Problem Statement
Design and simulate a 2-input CMOS NAND gate using switch-level modeling (`pmos` and `nmos` primitives) in Verilog HDL and verify its truth table.

## Approach and Key Concepts
- **Pull-Up Network**: Two `pmos` transistors in parallel (`p1`, `p2`) pull `y` to `vdd` when either `a = 0` or `b = 0`.
- **Pull-Down Network**: Two `nmos` transistors in series (`n1`, `n2` via intermediate wire `w`) pull `y` to `gnd` only when both `a = 1` and `b = 1`.

## How the Code Works
- `nand_gate` connects `p1` and `p2` in parallel between `vdd` and `y`, and `n1` and `n2` in series between `y` and `gnd`.
- `nand_gate_tb` applies all four input combinations (`00`, `01`, `10`, `11`) at `10 ns` intervals.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v
vvp sim
```

## Waveform
![Waveform](waveform.png)

- `0–30 ns` (`ab = 00, 01, 10`): `y = 1`.
- `30–40 ns` (`ab = 11`): `y = 0`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 2: 2-Input NAND Gate (Switch-Level)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Question 2: 2-Input NAND Gate (Switch-Level)** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
