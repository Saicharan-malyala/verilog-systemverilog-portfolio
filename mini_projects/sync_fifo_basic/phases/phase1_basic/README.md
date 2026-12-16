# Phase 1 — Basic FIFO Operations (Cases 1–8)

- **Testbench:** [`../../sync_fifo_basic_tb.sv`](../../sync_fifo_basic_tb.sv)
- **Status:** Passed (`Errors: 0, Warnings: 0`) — QuestaSim 2024.1 (`transcript.log` saved)
- **Transcript:** `transcript.log` *(saved after running `phase1`)*
- **Waveform:** `waveform.png` *(capture from QuestaSim Wave tab)*

## Cases Covered
| Case | Scenario | Expected Behavior |
|---|---|---|
| 1 | No operation | `count = 0`, `empty = 1` |
| 2 | Write only | Stores `10, 20, 30`; `wr_ptr = 3`, `count = 3` |
| 3 | Read only | Reads `10, 20`; `count = 1` |
| 4 | Simultaneous R/W | Writes `40, 50` while reading `30, 40`; `count` stays `1` |
| 5 | Empty condition | Drains remaining `50`; `empty = 1` |
| 6 | Full condition | Writes `8` items (`10..80`); `full = 1` |
| 7 | Overflow protection | Write `200` while `full = 1` blocked |
| 8 | Underflow protection | Extra read while `empty = 1` blocked; `data_out` holds |


## Run Commands (from `sim/`)
```bash
# Save backup transcript
vsim -c -do "set PHASE phase1; set MODE batch; do run_phase.do"

# Open GUI & stop at Wave tab for screenshot
vsim -do "set PHASE phase1; set MODE gui; do run_phase.do"
```

## Results & Notes
- Full cycle-by-cycle `$monitor` trace saved in [`transcript.log`](transcript.log).
- `Basic 8-case trace complete.` (`Time: 346 ns`, `Errors: 0, Warnings: 0`).
- Waveform screenshot: captured below.

![Phase 1 Waveform](waveform.png)
