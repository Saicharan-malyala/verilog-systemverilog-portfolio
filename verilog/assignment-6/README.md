# Assignment 6: Flip-Flops and Latches

1. [Question 1: D Flip-Flop with Asynchronous Reset](Question1/README.md)
2. [Question 2: D Flip-Flop with Synchronous Reset](Question2/README.md)
3. [Question 3: JK Flip-Flop with Asynchronous Reset](Question3/README.md)
4. [Question 4: SR Latch](Question4/README.md)
5. [Question 5: Gated SR Latch](Question5/README.md)
6. [Question 6: D Latch](Question6/README.md)
7. [Question 7: JK Latch](Question7/README.md)

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Assignment 6: Flip-Flops and Latches** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Checking clock/enable edges on the Vivado waveform for **Assignment 6: Flip-Flops and Latches** confirms proper sequential state updates, reset precedence, and zero unintended race conditions.
- **Next test case to add:** Add a glitch/reset-during-active-enable test case with self-checking assertions.
