# Signal Sequence Checking using wait_order()

## Problem Statement
Use `wait_order(red_on, green_on, yellow_on)` to verify both correct (`Red -> Green -> Yellow`) and wrong (`Red -> Yellow -> Green`) event sequences.

## Approach & Key Concepts
`wait_order()` with `else` branch for protocol/sequence checking.

## Code Summary
`run_cycle` forks `checker_proc` and `driver_proc` for 3 passing cycles and 2 failing cycles.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <module_name> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output reports `3 PASS, 2 FAIL`.

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **Signal Sequence Checking using wait_order()** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Reviewing QuestaSim transcript outputs for **Signal Sequence Checking using wait_order()** confirmed 2-state vs. 4-state behavior, packed/unpacked memory layout, and type-casting rules.
- **Next test case to add:** Add automated self-checking assertions for boundary values and X-propagation.
