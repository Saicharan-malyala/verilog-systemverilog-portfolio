# Phase 3 — Pointer Wrap-Around (Cases 20–23)

- **Testbench:** [`phase3_wrap_tb.sv`](phase3_wrap_tb.sv)
- **Status:** Passed (0 errors) — QuestaSim 2024.1 (`transcript.log` saved with Phase 1-style `$monitor` trace)
- **Transcript:** `transcript.log`
- **Waveform:** `waveform.png`

## Cases Covered
| Case | Scenario | Expected Behavior |
|---|---|---|
| 20 | Write pointer wrap (`7 -> 0`) | Returns to slot `0` at `FULL` after 8 writes |
| 21 | Read pointer wrap (`7 -> 0`) | Returns to slot `0` at `EMPTY` after 8 reads |
| 22 | Multiple write wraps | 5 full laps (40 writes) wrap cleanly without address errors |
| 23 | Multiple read wraps | 5 full laps (40 reads) return exact FIFO order |


## Run Commands (from `sim/`)
```bash
# Save backup transcript
vsim -c -do "set PHASE phase3; set MODE batch; do run_phase.do"

# Open GUI & stop at Wave tab for screenshot
vsim -do "set PHASE phase3; set MODE gui; do run_phase.do"
```

## Results & Notes
- Full cycle-by-cycle `$monitor` trace + pass checks saved in [`transcript.log`](transcript.log).
- `PHASE 3 RESULT: PASS (0 errors) — Cases 20–23 verified.` (`Time: 1036 ns`, `Errors: 0, Warnings: 0`).
- Waveform screenshot: captured below.

![Phase 3 Waveform](waveform.png)
