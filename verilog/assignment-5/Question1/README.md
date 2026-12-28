# Question 1: NOT Gate (Switch-Level)

## Problem Statement
Design and simulate a CMOS NOT gate using switch-level modeling (`pmos` and `nmos` primitives) in Verilog HDL and verify that the output is the complement of the input.

## Approach and Key Concepts
- **Switch-Level Modeling**: Uses `pmos` and `nmos` transistor primitives connected to `supply1 vdd` and `supply0 gnd`.
- **CMOS Inverter**: A pull-up `pmos` connects `y` to `vdd` when `a = 0`, and a pull-down `nmos` connects `y` to `gnd` when `a = 1`.

## How the Code Works
- `not_gate` instantiates `pmos p1 (y, vdd, a)` and `nmos n1 (y, gnd, a)`.
- `not_gate_tb` toggles `a` between `0` and `1` every `10 ns` and monitors `a` and `y`.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v
vvp sim
```

## Waveform
![Waveform](waveform.png)

- `0–10 ns` and `20–30 ns`: `a = 0` -> `y = 1`.
- `10–20 ns` and `30–40 ns`: `a = 1` -> `y = 0`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 1: NOT Gate (Switch-Level)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Question 1: NOT Gate (Switch-Level)** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
