# Generator-Driver-Monitor with Mailboxes, Semaphore & Events

## Problem Statement
Build a concurrent generator, driver, and monitor testbench using `mailbox`, `semaphore`, `event`, and `fork...join_none`.

## Approach & Key Concepts
Parameterized `mailbox #(transaction)`, `semaphore` for bus arbitration, `event test_done`, and `fork...join_none`.

## Code Summary
`generator()` randomizes 5 transactions into `gen2drv`; `driver()` drives `bus` under `bus_sem` and forwards to `drv2mon`; `monitor()` samples `bus` and triggers `test_done`.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c tb -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output shows all 5 randomized bytes (`b6`, `2b`, `c3`, `1e`, `e4`) driven and sampled with `TEST DONE at 25`.
