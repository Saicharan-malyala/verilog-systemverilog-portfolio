# Complete Traffic Signal Controller

## Problem Statement
Combine `fork...join`, named events, and `wait_order()` to run and verify a 3-cycle Red -> Green -> Yellow -> Red traffic controller.

## Approach & Key Concepts
Parallel processes (`fork...join`), event synchronization (`->`, `@`), and `wait_order()`.

## Code Summary
`red_proc`, `green_proc`, and `yellow_proc` cycle through `RED_T=10`, `GREEN_T=8`, `YELLOW_T=3` while `monitor_proc` verifies the event order.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <module_name> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output confirms `wait_order: Red -> Green -> Yellow PASS` across all 3 cycles.

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **Complete Traffic Signal Controller** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Reviewing QuestaSim transcript outputs for **Complete Traffic Signal Controller** confirmed 2-state vs. 4-state behavior, packed/unpacked memory layout, and type-casting rules.
- **Next test case to add:** Add automated self-checking assertions for boundary values and X-propagation.
