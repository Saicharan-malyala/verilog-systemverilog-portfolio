# Clocking Block with Input and Output Skew

## Problem Statement
Create a 4-bit up-counter interface with a clocking block using `input #1step` and `output #2ns` skew.

## Approach & Key Concepts
Clocking block skews (`default input #1step output #2ns`) for race-free driving and sampling.

## Code Summary
`skew_tb` drives `sig.cb.reset` and `sig.cb.enable` with `#2ns` output skew and checks `sig.count` across 11 count cycles and 3 hold cycles.

## How to Run
Compile and simulate `codes/design.sv` and `codes/testbench.sv` using QuestaSim (`vlog codes/design.sv codes/testbench.sv && vsim -c <tb_module> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output shows `PASS: Reset`, `Count = 1` through `10`, `Final Count = 11`, and `Hold = 11`.

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **Clocking Block with Input and Output Skew** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Inspecting the QuestaSim transcript for **Clocking Block with Input and Output Skew** confirmed how modport directions and clocking-block skews synchronize testbench-to-DUT signal sampling.
- **Next test case to add:** Add a negative test driving conflicting directions or checking skew boundaries.
