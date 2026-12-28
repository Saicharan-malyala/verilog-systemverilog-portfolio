# Shared Resource Control using Semaphore

## Problem Statement
Use a single-key `semaphore crossing_key` to ensure North-South and East-West signals are never green simultaneously.

## Approach & Key Concepts
Mutual exclusion with `semaphore` (`get(1)` / `put(1)`).

## Code Summary
`ns_signal` and `ew_signal` each acquire `crossing_key` before setting their green flag and release it afterward; an `always` block checks for overlap.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <module_name> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output confirms `VERIFIED: both roads were never green at the same time`.

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **Shared Resource Control using Semaphore** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Tracing QuestaSim execution order for **Shared Resource Control using Semaphore** confirmed how parallel threads, mailboxes, and semaphores prevent race conditions and synchronize producer-consumer flows.
- **Next test case to add:** Add a timeout watchdog check to detect deadlocks under contention.
