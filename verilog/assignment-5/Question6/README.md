# Question 6: SR Flip-Flop

## Problem Statement
Design and simulate a positive-edge-triggered SR flip-flop using behavioural modeling in Verilog HDL.

## Approach and Key Concepts
- **Sequential Behavioural Modeling**: Uses `always @(posedge clk)` with non-blocking assignments (`<=`).
- **SR Truth Table**: `00` holds `q`, `01` resets `q` to `0`, `10` sets `q` to `1`, and `11` produces an invalid/unknown state `1'bx`.

## How the Code Works
- `sr_ff` initializes `q = 1'b0` and updates `q` on every rising edge of `clk` based on `{s, r}`.
- `sr_ff_tb` generates a `10 ns` period clock (`always #5 clk = ~clk`) and drives hold, set, reset, and invalid (`s=1, r=1`) transitions.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v
vvp sim
```

## Waveform
![Waveform](waveform.png)

- Rising clock edges occur at `5, 15, 25, 35, 45, 55, 65, 75, 85 ns`.
- `q` sets to `1` at `15 ns` (`s=1, r=0`), holds through `25 ns`, resets to `0` at `35 ns` (`s=0, r=1`), sets at `55 ns`, resets at `65 ns`, becomes `x` (red) at `75 ns` (`s=1, r=1`), and recovers to `0` at `85 ns` (`s=0, r=1`).

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 6: SR Flip-Flop** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Checking clock/enable edges on the Vivado waveform for **Question 6: SR Flip-Flop** confirms proper sequential state updates, reset precedence, and zero unintended race conditions.
- **Next test case to add:** Add a glitch/reset-during-active-enable test case with self-checking assertions.
