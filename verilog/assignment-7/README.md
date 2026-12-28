# Assignment 7: Counters and Shift Registers

1. [Question 1: 4-bit Synchronous Up Counter](Question1/README.md)
2. [Question 2: 4-bit Synchronous Down Counter](Question2/README.md)
3. [Question 3: 4-bit Up/Down Counter](Question3/README.md)
4. [Question 4: 4-bit SISO Shift Register](Question4/README.md)
5. [Question 5: 4-bit SIPO Shift Register](Question5/README.md)
6. [Question 6: 4-bit PISO Shift Register](Question6/README.md)
7. [Question 7: 4-bit PIPO Shift Register](Question7/README.md)
8. [Question 8: 4-bit Ring Counter](Question8/README.md)

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Assignment 7: Counters and Shift Registers** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Inspecting clock-edge transitions for **Assignment 7: Counters and Shift Registers** on the Vivado waveform verifies synchronous count progression, modulus wrap-around, and reset behavior.
- **Next test case to add:** Add a mid-count reset/enable-toggle test case to verify count hold and clean recovery.
