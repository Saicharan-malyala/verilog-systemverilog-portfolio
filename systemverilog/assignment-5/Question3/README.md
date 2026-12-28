# Event-Based Signal Synchronization

## Problem Statement
Synchronize `red_proc`, `green_proc`, and `yellow_proc` across 3 cycles using named events `red_done`, `green_done`, and `yellow_done`.

## Approach & Key Concepts
Named `event` triggering (`->`) and waiting (`@(event)`).

## Code Summary
Each signal process waits for the previous signal's `*_done` event, holds for its duration (`10`, `8`, `3`), and triggers its own `*_done` event.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <module_name> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output shows 3 sequential Red -> Green -> Yellow cycles.

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **Event-Based Signal Synchronization** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Tracing QuestaSim execution order for **Event-Based Signal Synchronization** confirmed how parallel threads, mailboxes, and semaphores prevent race conditions and synchronize producer-consumer flows.
- **Next test case to add:** Add a timeout watchdog check to detect deadlocks under contention.
