# Event Triggered State vs. Persistent Triggering

## Problem Statement
Compare `->` vs `->>` event triggering and `@(event)` vs `wait(event.triggered)` in the same time step.

## Approach & Key Concepts
Blocking (`->`) vs nonblocking (`->>`) event triggers and race-free `wait(event.triggered)`.

## Code Summary
`p4_event_triggered` triggers `signal_change` with both `->` and `->>` at `T=5` while two waiters use `@(signal_change)` and `wait(signal_change.triggered)`.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <module_name> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output shows `@(signal_change)` detecting 2 triggers and `wait(signal_change.triggered)` detecting 1 at `T=5`.

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **Event Triggered State vs. Persistent Triggering** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Tracing QuestaSim execution order for **Event Triggered State vs. Persistent Triggering** confirmed how parallel threads, mailboxes, and semaphores prevent race conditions and synchronize producer-consumer flows.
- **Next test case to add:** Add a timeout watchdog check to detect deadlocks under contention.
