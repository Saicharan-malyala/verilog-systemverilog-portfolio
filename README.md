# Verilog & SystemVerilog Portfolio

A structured collection of Verilog HDL and SystemVerilog lab assignments covering combinational, switch-level, sequential, memory, finite state machine (FSM), interface, OOP, constrained randomization, and concurrent verification designs with testbenches and simulation outputs.

## Repository Structure
```text
verilog-systemverilog-portfolio/
├── README.md
├── mini_projects/
│   ├── sync_fifo/
│   │   ├── rtl/sync_fifo.sv
│   │   ├── tb_class/ (modular SystemVerilog TB)
│   │   ├── sim/ (run_questa.do, coverage reports)
│   │   ├── waveforms/ (Vivado timing diagrams)
│   │   ├── logs/ (Tcl simulation logs)
│   │   ├── tb_architecture.svg
│   │   └── README.md
│   └── sync_fifo_basic/
│       ├── sync_fifo_basic.sv
│       ├── sync_fifo_basic_tb.sv
│       ├── phases/ (Phases 1–5: TBs, transcripts & waveforms)
│       ├── docs/sync_fifo_basic_arch.svg
│       ├── sim/ (run_phase.do, run_questa.do, README.md)
│       ├── JOURNEY.md
│       └── README.md
├── verilog/
│   ├── assignment-1/
│   │   ├── README.md
│   │   ├── Question1a/
│   │   │   ├── codes/
│   │   │   │   ├── design.v
│   │   │   │   └── testbench.v
│   │   │   ├── waveform.png
│   │   │   └── README.md
│   │   └── Question1b/ ... Question6/
│   ├── assignment-2/ ... assignment-9/
└── systemverilog/
    ├── assignment-1/
    │   ├── README.md
    │   ├── Question1/
    │   │   ├── codes/
    │   │   │   └── design.sv
    │   │   ├── waveform.png
    │   │   └── README.md
    │   └── Question2/ ... Question7/
    └── assignment-2/ ... assignment-5/
```

## Mini Projects
| Project | Focus Area | Key Highlights | Link |
| :--- | :--- | :--- | :--- |
| Synchronous FIFO (8x8) | SystemVerilog Class-Based Verification & Timing-Diagram Debug | Custom SV TB (`tb_architecture.svg`), Queue Scoreboard, 1 Clean Pass + 3 Fault-Injection Case Studies (Vivado Waveforms & Tcl Logs), QuestaSim Code Coverage | [mini_projects/sync_fifo](mini_projects/sync_fifo/README.md) |
| Synchronous FIFO Basic (8x8) | Counter-Based RTL & Phased Verification (Cases 1–31) | Plain module SV RTL (`sync_fifo_basic.sv`), PCB-routed architecture SVG, 5 phased verification runs (`$monitor` traces → automated self-checking & random stress), Learning Journey | [mini_projects/sync_fifo_basic](mini_projects/sync_fifo_basic/README.md) |

## Verilog Assignments
| Assignment | Focus Area | Key Topics | Link |
| :--- | :--- | :--- | :--- |
| Assignment 1 | Dataflow Modeling & Operators | MUX, DEMUX, Logic Gates, Half/Full Adder & Subtractor, 4-bit Adder, 8x1/64x1 MUX, Shift, Equality & Relational Comparators | [verilog/assignment-1](verilog/assignment-1/README.md) |
| Assignment 2 | Behavioural Modeling — Combinational Circuits | Logic Gates, 2:1 MUX, Half Adder, Full Adder, 2:4 Decoder, 4:1 MUX, 4-bit Comparator | [verilog/assignment-2](verilog/assignment-2/README.md) |
| Assignment 3 | Gate-Level & Dataflow Modeling | Gate-Level Logic Gates & 2:1 MUX; Dataflow Half Adder, 2:1 MUX, 2:4 Decoder, 1-bit Comparator, 4:1 MUX | [verilog/assignment-3](verilog/assignment-3/README.md) |
| Assignment 4 | Behavioural Combinational Arithmetic & Converters | 4-bit Adder/Subtractor, BCD-to-7-Segment, 4-bit ALU, Inc/Dec, Ripple Carry Adder, Carry Look-Ahead Adder, Binary-to-Gray | [verilog/assignment-4](verilog/assignment-4/README.md) |
| Assignment 5 | Switch-Level MOS & Behavioural Flip-Flops | MOS NOT, NAND, OR, XOR, NOR; Positive-Edge SR, JK, D, T Flip-Flops | [verilog/assignment-5](verilog/assignment-5/README.md) |
| Assignment 6 | Flip-Flops with Reset & Latches | D-FF (Async/Sync Reset), JK-FF (Async Reset), SR Latch, Gated SR Latch, D Latch, JK Latch | [verilog/assignment-6](verilog/assignment-6/README.md) |
| Assignment 7 | Counters & Shift Registers | 4-bit Up, Down, Up/Down Counters; SISO, SIPO, PISO, PIPO Shift Registers, Ring Counter | [verilog/assignment-7](verilog/assignment-7/README.md) |
| Assignment 8 | MOD Counters & Sequence Detectors (FSMs) | MOD-10, MOD-6, MOD-12 Counters; 101 & 1101 Moore/Mealy Overlapping & Non-Overlapping FSMs | [verilog/assignment-8](verilog/assignment-8/README.md) |
| Assignment 9 | Advanced Sequential, Memory & FSMs | Full Adder (VCD), Blocking vs Non-Blocking, /2 Clock Divider, 16-bit & 8-bit Shift Regs, 512B Sync RAM, 1331 Mealy (Gray), CDAC Moore (One-Hot) | [verilog/assignment-9](verilog/assignment-9/README.md) |

## SystemVerilog Assignments
| Assignment | Focus Area | Key Topics | Link |
| :--- | :--- | :--- | :--- |
| Assignment 1 | Data Types, Structs, Unions & Enums | Packed/Unpacked Structs, Packed Unions, 2-State vs 4-State, Sign Extension, Enum Casting & Methods | [systemverilog/assignment-1](systemverilog/assignment-1/README.md) |
| Assignment 2 | Interfaces, Modports & Clocking Blocks | `adder_if`, `counter_if` with Modports, Clocking Blocks, Input/Output Skew, Up/Down Counter, Shift Register | [systemverilog/assignment-2](systemverilog/assignment-2/README.md) |
| Assignment 3 | Program Blocks & OOP | Calculator Class, Vehicle Inheritance, Employee Polymorphism, ATM Abstraction, Memory Controller Verification | [systemverilog/assignment-3](systemverilog/assignment-3/README.md) |
| Assignment 4 | IPC, Data Structures & Constrained Randomization | Generator-Driver-Monitor (`mailbox`, `semaphore`, `event`), Associative Arrays & Queues, Soft/Dist/Inline Constraints | [systemverilog/assignment-4](systemverilog/assignment-4/README.md) |
| Assignment 5 | Concurrency, Events, Semaphores & Mailboxes | `fork...join`/`join_any`/`join_none`, Event Sync, `wait_order()`, Semaphore Mutual Exclusion, Mailbox Controller | [systemverilog/assignment-5](systemverilog/assignment-5/README.md) |

## Tools Used
- **Languages:** Verilog HDL, SystemVerilog
- **Simulation & Synthesis:** Xilinx Vivado Simulator, Mentor/Siemens QuestaSim, GTKWave (VCD)
