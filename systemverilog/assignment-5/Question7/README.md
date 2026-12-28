# Vehicle Sensor & Controller using Mailbox

## Problem Statement
Connect a `sensor()` process and `controller()` process via `mailbox #(int) sensor_mb` to adapt green duration based on vehicle count.

## Approach & Key Concepts
Inter-process communication using `mailbox` (`put()`, `get()`, `num()`).

## Code Summary
`sensor()` sends 10 random vehicle counts (`0..30`); `controller()` selects `BASE_GREEN` (`8`) or `LONG_GREEN` (`14`) when count > `THRESHOLD` (`15`).

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <module_name> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output logs all 10 transactions (`normal` vs `HEAVY`) and finishes at `T=116`.

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **Vehicle Sensor & Controller using Mailbox** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Reviewing QuestaSim outputs for **Vehicle Sensor & Controller using Mailbox** confirmed how encapsulation, virtual methods, and dynamic dispatch structure reusable verification components.
- **Next test case to add:** Extend the class hierarchy with a constrained-random transaction test.
