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
