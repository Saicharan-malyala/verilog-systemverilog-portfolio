# Employee Salary Polymorphism

## Problem Statement
Use `virtual` methods and a base-class `employee` handle to compute salaries for `permanent_employee` and `contract_employee`.

## Approach & Key Concepts
OOP polymorphism (`virtual function calculate_salary()`).

## Code Summary
`employee_test` assigns `perm` and `cont` objects to base handle `emp` and calls `emp.calculate_salary()`.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <program_name> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output displays `62000` for Permanent (ID 101) and `35000` for Contract (ID 201).

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **Employee Salary Polymorphism** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Reviewing QuestaSim outputs for **Employee Salary Polymorphism** confirmed how encapsulation, virtual methods, and dynamic dispatch structure reusable verification components.
- **Next test case to add:** Extend the class hierarchy with a constrained-random transaction test.
