# Clocking Block for a Counter

## Problem Statement
Add a `clocking cb @(posedge clock)` block to `counter_if` and drive `reset`/`enable` through it.

## Approach & Key Concepts
SystemVerilog `clocking` block with `default input #1step output #0`.

## Code Summary
`tb_cb_counter` drives `sig.cb.reset` and `sig.cb.enable` using non-blocking assignments synchronized to `@(sig.cb)`.

## How to Run
Compile and simulate `codes/design.sv` and `codes/testbench.sv` using QuestaSim (`vlog codes/design.sv codes/testbench.sv && vsim -c <tb_module> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output shows `PASS: Reset`, `Count=1` through `15`, wrap-around `0`–`3`, and `Hold=3`.

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **Clocking Block for a Counter** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Inspecting the QuestaSim transcript for **Clocking Block for a Counter** confirmed how modport directions and clocking-block skews synchronize testbench-to-DUT signal sampling.
- **Next test case to add:** Add a negative test driving conflicting directions or checking skew boundaries.
