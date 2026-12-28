# Sign Extension (Signed vs. Unsigned)

## Problem Statement
Observe sign extension when assigning `8'hFF` from signed `byte` and unsigned `logic [7:0]` into 32-bit `int` and 16-bit `logic [15:0]`.

## Approach & Key Concepts
Signed (`byte`, `int`) vs. unsigned (`logic [7:0]`, `logic [15:0]`) assignment and sign extension.

## Code Summary
`five` assigns `8'hFF` to `s_byte` and `u_byte`, then assigns them to `result_signed` and `result_unsigned`.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <top_module> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output shows `result_signed: -1 (ffffffff)` due to sign extension and `result_unsigned: 255 (00ff)` due to zero extension.

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **Sign Extension (Signed vs. Unsigned)** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Reviewing QuestaSim transcript outputs for **Sign Extension (Signed vs. Unsigned)** confirmed 2-state vs. 4-state behavior, packed/unpacked memory layout, and type-casting rules.
- **Next test case to add:** Add automated self-checking assertions for boundary values and X-propagation.
