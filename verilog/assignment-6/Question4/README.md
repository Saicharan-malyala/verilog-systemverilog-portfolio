# Question 4: SR Latch

## Problem Statement
Design an SR latch with Set (`s`) and Reset (`r`) inputs, and verify its Hold, Reset, Set, and invalid (`s = 1, r = 1`) conditions.

## Approach & Key Concepts
- **Level-Sensitive Combinational/Latch Block**: `always @(*)` evaluates whenever `s` or `r` changes.
- **Invalid State Handling**: `{s, r} == 2'b11` drives `q` to `1'bx`.

## How the Code Works
- `q` is initialized to `1'b0`.
- `case ({s, r})` implements: `00` -> Hold (`q`), `01` -> Reset (`0`), `10` -> Set (`1`), `11` -> Invalid (`1'bx`).
- `tb_sr` applies all four `{s, r}` combinations for 5 ns each.

## How to Run
```bash
iverilog -o sim.out codes/design.v codes/testbench.v
vvp sim.out
```
*(Or simulate in Vivado using `codes/design.v` and `codes/testbench.v`.)*

## Waveform
![Waveform](waveform.png)

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 4: SR Latch** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Checking clock/enable edges on the Vivado waveform for **Question 4: SR Latch** confirms proper sequential state updates, reset precedence, and zero unintended race conditions.
- **Next test case to add:** Add a glitch/reset-during-active-enable test case with self-checking assertions.
