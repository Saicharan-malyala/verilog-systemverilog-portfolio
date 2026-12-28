# Clocking Block for an 8-bit Register

## Problem Statement
Design an 8-bit synchronous register with an interface and clocking block, verifying synchronous reset and data storage.

## Approach & Key Concepts
SystemVerilog `interface` (`counter_8reg`) with `clocking cb @(posedge clock)` and `always_ff`.

## Code Summary
`register_8bit` stores `sig.in` on `posedge sig.clock` unless `sig.reset` is high; `tb_register` tests reset, `8'hA5`, `8'h3C`, `8'hF0`, and reset during operation.

## How to Run
Compile and simulate `codes/design.sv` and `codes/testbench.sv` using QuestaSim (`vlog codes/design.sv codes/testbench.sv && vsim -c <tb_module> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output confirms `PASS: Synchronous Reset`, `a5`, `3c`, `f0`, and `PASS: Reset During Operation`.

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **Clocking Block for an 8-bit Register** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Inspecting the QuestaSim transcript for **Clocking Block for an 8-bit Register** confirmed how modport directions and clocking-block skews synchronize testbench-to-DUT signal sampling.
- **Next test case to add:** Add a negative test driving conflicting directions or checking skew boundaries.
