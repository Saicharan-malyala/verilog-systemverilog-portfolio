# Strict Enum Type Rules & Casting

## Problem Statement
Demonstrate SystemVerilog enum type checking by assigning an integer directly, then using explicit casting `traffic_light_e'(1)` and out-of-bounds `traffic_light_e'(3)`.

## Approach & Key Concepts
Strongly typed `enum` and explicit static casting (`type'(val)`).

## Code Summary
`six` casts `1` (`YELLOW`) and `3` (out-of-bounds) to `traffic_light_e` and prints `.name()` and integer value.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <top_module> -do "run -all; quit"`).

## Waveform / Output
![Waveform 1](waveform_1.png)

![Waveform 2](waveform_2.png)

The first output shows compiler warning `vlog-8386` for direct integer assignment; the second shows `YELLOW (1)` and empty name for out-of-bounds `3`.

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **Strict Enum Type Rules & Casting** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Reviewing QuestaSim transcript outputs for **Strict Enum Type Rules & Casting** confirmed 2-state vs. 4-state behavior, packed/unpacked memory layout, and type-casting rules.
- **Next test case to add:** Add automated self-checking assertions for boundary values and X-propagation.
