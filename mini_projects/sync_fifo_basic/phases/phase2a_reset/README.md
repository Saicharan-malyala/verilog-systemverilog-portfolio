# Phase 2a — Reset Verification (Cases 9–11)

- **Testbench:** [`phase2a_reset_tb.sv`](phase2a_reset_tb.sv)
- **Status:** Passed (0 errors) — QuestaSim 2024.1 (`transcript.log` saved with Phase 1-style `$monitor` trace)
- **Transcript:** `transcript.log`
- **Waveform:** `waveform.png` *(recommended: zoom per case if needed)*

## Cases Covered
| Case | Scenario | Expected Behavior |
|---|---|---|
| 9 | Reset during active op | Async `rst_n = 0` clears `count`, pointers, `full`, `data_out` immediately and holds across `posedge clk`; post-reset write/read recovers |
| 10 | Reset while FULL | Clears from `count = 8`, `full = 1` back to `count = 0`, `empty = 1` |
| 11 | Reset with partial data | Clears from `count = 4` back to initial empty state |


## Run Commands (from `sim/`)
```bash
# Save backup transcript
vsim -c -do "set PHASE phase2a; set MODE batch; do run_phase.do"

# Open GUI & stop at Wave tab for screenshot
vsim -do "set PHASE phase2a; set MODE gui; do run_phase.do"
```

## Results & Notes
- Full cycle-by-cycle `$monitor` trace + pass checks saved in [`transcript.log`](transcript.log).
- `PHASE 2A RESULT: PASS (0 errors) — Cases 9–11 verified.` (`Errors: 0, Warnings: 0`).
- Waveform screenshot: captured below.

![Phase 2a Waveform](waveform.png)
