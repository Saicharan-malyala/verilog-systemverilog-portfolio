# Generator-Driver-Monitor with Mailboxes, Semaphore & Events

## Problem Statement
Build a concurrent generator, driver, and monitor testbench using `mailbox`, `semaphore`, `event`, and `fork...join_none`.

## Approach & Key Concepts
Parameterized `mailbox #(transaction)`, `semaphore` for bus arbitration, `event test_done`, and `fork...join_none`.

## Code Summary
`generator()` randomizes 5 transactions into `gen2drv`; `driver()` drives `bus` under `bus_sem` and forwards to `drv2mon`; `monitor()` samples `bus` and triggers `test_done`.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c tb -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output shows all 5 randomized bytes (`b6`, `2b`, `c3`, `1e`, `e4`) driven and sampled with `TEST DONE at 25`.

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **Generator-Driver-Monitor with Mailboxes, Semaphore & Events** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Tracing QuestaSim execution order for **Generator-Driver-Monitor with Mailboxes, Semaphore & Events** confirmed how parallel threads, mailboxes, and semaphores prevent race conditions and synchronize producer-consumer flows.
- **Next test case to add:** Add a timeout watchdog check to detect deadlocks under contention.
