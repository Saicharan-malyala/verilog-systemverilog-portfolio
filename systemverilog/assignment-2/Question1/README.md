# 4-bit Adder using Interface

## Problem Statement
Create an interface `adder_if` with two 4-bit inputs and a 5-bit output, design a 4-bit adder using it, and verify 16 random combinations.

## Approach & Key Concepts
SystemVerilog `interface` bundling `a`, `b`, and `sum`.

## Code Summary
`adder_4_bit` computes `add_bus.sum = add_bus.a + add_bus.b`; `tb_adder_if` drives 16 `$random` pairs and checks the sum.

## How to Run
Compile and simulate `codes/design.sv` and `codes/testbench.sv` using QuestaSim (`vlog codes/design.sv codes/testbench.sv && vsim -c <tb_module> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim console output shows all 16 randomized addition tests passing.

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **4-bit Adder using Interface** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Inspecting the QuestaSim transcript for **4-bit Adder using Interface** confirmed how modport directions and clocking-block skews synchronize testbench-to-DUT signal sampling.
- **Next test case to add:** Add a negative test driving conflicting directions or checking skew boundaries.
