# SystemVerilog Assignment 5 — Concurrency, Events, Semaphores & Mailboxes

| Question | Topic | Link |
| :--- | :--- | :--- |
| Question1 | Concurrent Traffic Signals using fork...join | [Question1](Question1/README.md) |
| Question2 | fork...join, fork...join_any & fork...join_none | [Question2](Question2/README.md) |
| Question3 | Event-Based Signal Synchronization | [Question3](Question3/README.md) |
| Question4 | Event Triggered State vs. Persistent Triggering | [Question4](Question4/README.md) |
| Question5 | Signal Sequence Checking using wait_order() | [Question5](Question5/README.md) |
| Question6 | Shared Resource Control using Semaphore | [Question6](Question6/README.md) |
| Question7 | Vehicle Sensor & Controller using Mailbox | [Question7](Question7/README.md) |
| Question8 | Complete Traffic Signal Controller | [Question8](Question8/README.md) |

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **SystemVerilog Assignment 5 — Concurrency, Events, Semaphores & Mailboxes** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Tracing QuestaSim execution order for **SystemVerilog Assignment 5 — Concurrency, Events, Semaphores & Mailboxes** confirmed how parallel threads, mailboxes, and semaphores prevent race conditions and synchronize producer-consumer flows.
- **Next test case to add:** Add a timeout watchdog check to detect deadlocks under contention.
