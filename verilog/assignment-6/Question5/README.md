# Question 5: Gated SR Latch

## Problem Statement
Design a gated SR latch with `s`, `r`, and `en` (Enable) inputs, and verify that it responds to `s` and `r` only when `en` is active (`1`) and retains its state when `en` is inactive (`0`).

## Approach & Key Concepts
- **Gated Level-Sensitive Latch**: `always @(en or s or r)` updates `q` only when `if (en)` is true; omitting `else` infers latch retention when `en == 0`.
- **Case Mapping**: `2'b00` holds `q`, `2'b01` resets `q` to `0`, and `2'b10` sets `q` to `1`.

## How the Code Works
- When `en = 1`, `s = 1, r = 0` sets `q = 1`, and `s = 0, r = 1` resets `q = 0`.
- When `en = 0`, changes on `s` and `r` are ignored and `q` holds its previous value.

## How to Run
```bash
iverilog -o sim.out codes/design.v codes/testbench.v
vvp sim.out
```
*(Or simulate in Vivado using `codes/design.v` and `codes/testbench.v`.)*

## Waveform
![Waveform](waveform.png)

- At `0 ns`, `en = 1, s = 0, r = 1` resets `q` to `0`; at `10 ns`, `s = 1, r = 0` sets `q` to `1`.
- From `20 ns` to `40 ns`, `en = 0`, so `q` remains `1` despite `r = 1` and `s = 1` transitions.
- At `50 ns` (`en = 1, r = 1`), `q` resets to `0`, and at `90 ns` (`en = 1, s = 1, r = 0`), `q` sets back to `1`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 5: Gated SR Latch** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Checking clock/enable edges on the Vivado waveform for **Question 5: Gated SR Latch** confirms proper sequential state updates, reset precedence, and zero unintended race conditions.
- **Next test case to add:** Add a glitch/reset-during-active-enable test case with self-checking assertions.
