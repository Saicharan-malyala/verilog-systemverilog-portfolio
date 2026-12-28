# Question 5: 4-bit SIPO Shift Register

## Problem Statement
Design a 4-bit Serial-In Parallel-Out (SIPO) shift register and verify serial data input and 4-bit parallel output.

## Approach & Key Concepts
- **Shift-and-Expose**: Shifts `sin` into `q[0]` via `{q[2:0], sin}` on every `posedge clk`, exposing all 4 bits simultaneously on `q[3:0]`.

## How the Code Works
- `rst = 1` clears `q` to `4'b0000`.
- On each rising clock edge, `q` shifts left and captures `sin` in `q[0]`.

## How to Run
```bash
iverilog -o sim.out codes/design.v codes/testbench.v
vvp sim.out
```
*(Or simulate in Vivado using `codes/design.v` and `codes/testbench.v`.)*

## Waveform
![Waveform](waveform.png)

- Serial input `1, 0, 1, 1` is shifted in starting after `rst` drops at `12 ns`.
- `q[3:0]` updates on each `posedge clk`: `0` -> `1` (`0001`) -> `2` (`0010`) -> `5` (`0101`) -> `11` (`1011`), then shifts out as `6, 12, 8` when `sin = 0`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 5: 4-bit SIPO Shift Register** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Checking clock/enable edges on the Vivado waveform for **Question 5: 4-bit SIPO Shift Register** confirms proper sequential state updates, reset precedence, and zero unintended race conditions.
- **Next test case to add:** Add a glitch/reset-during-active-enable test case with self-checking assertions.
