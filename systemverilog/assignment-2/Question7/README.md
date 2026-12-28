# 4-bit Shift Register with Interface & Clocking Block

## Problem Statement
Design a 4-bit shift register using `shift_if` (modports + clocking block) and verify reset, enable, and serial shifting.

## Approach & Key Concepts
Interface with `dut`/`tb` modports, `clocking cb`, and left-shift `{sig.parallel_out[2:0], sig.serial_in}`.

## Code Summary
`shift_register` shifts `serial_in` into LSB on `posedge sig.clock` when `enable` is high; `tb_shift` shifts `1, 0, 1, 1` and checks `parallel_out`.

## How to Run
Compile and simulate `codes/design.sv` and `codes/testbench.sv` using QuestaSim (`vlog codes/design.sv codes/testbench.sv && vsim -c <tb_module> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output shows `PASS: Output=0000`, `FAIL` on intermediate 1-cycle-offset checks, and `PASS: Output=1011` at the end.

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **4-bit Shift Register with Interface & Clocking Block** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Inspecting the QuestaSim transcript for **4-bit Shift Register with Interface & Clocking Block** confirmed how modport directions and clocking-block skews synchronize testbench-to-DUT signal sampling.
- **Next test case to add:** Add a negative test driving conflicting directions or checking skew boundaries.
