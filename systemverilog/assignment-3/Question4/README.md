# ATM Operations Abstraction

## Problem Statement
Create a `virtual class atm_operation` with `pure virtual` methods `withdraw()` and `check_balance()` implemented by `savings_account` and `current_account`.

## Approach & Key Concepts
Abstract base class (`virtual class`) and `pure virtual` methods.

## Code Summary
`savings_account` enforces a minimum balance of 500; `current_account` allows overdraft up to -5000.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <program_name> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output shows valid withdrawals, denied transactions, and updated balances (`6000` and `-3000`).

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **ATM Operations Abstraction** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Reviewing QuestaSim outputs for **ATM Operations Abstraction** confirmed how encapsulation, virtual methods, and dynamic dispatch structure reusable verification components.
- **Next test case to add:** Extend the class hierarchy with a constrained-random transaction test.
