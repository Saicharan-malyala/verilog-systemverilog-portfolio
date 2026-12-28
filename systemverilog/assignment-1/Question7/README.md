# Enum Methods & FSM Sequence Looper

## Problem Statement
Iterate through all states of `packet_state_e` (`IDLE`, `HEADER`, `PAYLOAD`, `CRC`, `EOP`) using `.first()`, `.num()`, `.next()`, and `.name()`.

## Approach & Key Concepts
Built-in enum methods for generic state-machine traversal.

## Code Summary
`seven` starts at `state.first()` and loops `state.num()` times, printing each state value and `.name()` before advancing with `.next()`.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <top_module> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output lists all 5 states from `0 (IDLE)` to `4 (EOP)`.

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **Enum Methods & FSM Sequence Looper** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Reviewing QuestaSim outputs for **Enum Methods & FSM Sequence Looper** confirmed how encapsulation, virtual methods, and dynamic dispatch structure reusable verification components.
- **Next test case to add:** Extend the class hierarchy with a constrained-random transaction test.
