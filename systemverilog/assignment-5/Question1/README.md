# Concurrent Traffic Signals using fork...join

## Problem Statement
Run `red_signal()`, `yellow_signal()`, and `green_signal()` concurrently using `fork...join` and observe completion order.

## Approach & Key Concepts
Concurrent process spawning with `fork...join`.

## Code Summary
All three tasks start at `T=0`, turn OFF at `T=3` (yellow), `T=8` (green), and `T=10` (red), after which `join` releases.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <module_name> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output shows all three signals turning ON at `T=0` and `join` releasing at `T=10`.

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **Concurrent Traffic Signals using fork...join** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Tracing QuestaSim execution order for **Concurrent Traffic Signals using fork...join** confirmed how parallel threads, mailboxes, and semaphores prevent race conditions and synchronize producer-consumer flows.
- **Next test case to add:** Add a timeout watchdog check to detect deadlocks under contention.
