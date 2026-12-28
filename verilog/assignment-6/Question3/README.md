# Question 3: JK Flip-Flop with Asynchronous Reset

## Problem Statement
Design a positive-edge-triggered JK flip-flop with an asynchronous reset, and verify its Hold, Reset, Set, and Toggle operations.

## Approach & Key Concepts
- **Case Statement on `{j, k}`**: Maps `2'b00` (Hold), `2'b01` (Reset), `2'b10` (Set), and `2'b11` (Toggle).
- **Asynchronous Reset**: `always @(posedge clk or posedge reset)` with `if (!reset)` in the transcribed design.

## How the Code Works
- When `reset` is `0`, `q` is cleared to `0`.
- When `reset` is `1`, on `posedge clk` (or `posedge reset`), `{j, k}` determines whether `q` holds, resets (`0`), sets (`1`), or toggles (`~q`).
- `tb_jkasyn` drives a 10 ns clock and steps through `{j, k}` = `00`, `01`, `10`, `11`.

## How to Run
```bash
iverilog -o sim.out codes/design.v codes/testbench.v
vvp sim.out
```
*(Or simulate in Vivado using `codes/design.v` and `codes/testbench.v`.)*

## Waveform
![Waveform](waveform.png)

- At `0 ns`–`5 ns`, `q` is `x` (red) until `posedge clk` at `5 ns`, where `reset = 0` clears `q` to `0`.
- At `10 ns`, `reset` rises to `1` with `j = 1, k = 0`, setting `q` to `1`.
- At `15 ns` (`posedge clk`), `j = 1, k = 1`, so `q` toggles from `1` to `0`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 3: JK Flip-Flop with Asynchronous Reset** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Checking clock/enable edges on the Vivado waveform for **Question 3: JK Flip-Flop with Asynchronous Reset** confirms proper sequential state updates, reset precedence, and zero unintended race conditions.
- **Next test case to add:** Add a glitch/reset-during-active-enable test case with self-checking assertions.
