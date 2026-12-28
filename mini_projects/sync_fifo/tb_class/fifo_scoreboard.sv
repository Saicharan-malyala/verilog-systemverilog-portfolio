// -----------------------------------------------------------------------------
// fifo_scoreboard.sv
// Clean queue-based scoreboard checking:
// - reset state (overrides write_en/read_en)
// - accepted writes & write_ptr increment
// - overflow writes ignored & write_ptr frozen (prints [INFO])
// - accepted reads, read_ptr increment & read_data match
// - underflow reads ignored, read_ptr & read_data frozen (prints [INFO])
// - idle cycles keep pointers & read_data frozen
// - full & empty flags always match expected_queue.size()
// -----------------------------------------------------------------------------

class fifo_scoreboard;
    mailbox #(fifo_transaction) monitor_to_scoreboard;
    bit [7:0] expected_queue[$];
    int       cycle_count = 0;
    int       error_count = 0;

    function new(mailbox #(fifo_transaction) monitor_to_scoreboard);
        this.monitor_to_scoreboard = monitor_to_scoreboard;
    endfunction

    task run();
        fifo_transaction observed;
        bit [7:0]        expected_data;

        forever begin
            monitor_to_scoreboard.get(observed);
            cycle_count++;

            if (observed.reset) begin
                if (expected_queue.size() > 0)
                    $display("[INFO] Cycle %0d: mid-op reset cleared %0d queued byte(s)",
                             cycle_count, expected_queue.size());
                expected_queue.delete();
                if (observed.write_ptr_after !== 4'd0 || observed.read_ptr_after !== 4'd0 ||
                    observed.read_data_after !== 8'd0 || observed.empty_after    !== 1'b1 ||
                    observed.full_after      !== 1'b0) begin
                    error_count++;
                    $display("[SCB FAIL] Cycle %0d: reset mismatch wr_ptr=%0d rd_ptr=%0d full=%0b empty=%0b rdata=0x%02h",
                             cycle_count, observed.write_ptr_after, observed.read_ptr_after,
                             observed.full_after, observed.empty_after, observed.read_data_after);
                end
                continue;
            end

            // Write check (accepted only when !full_before)
            if (observed.write_en && !observed.full_before) begin
                expected_queue.push_back(observed.write_data);
                if (observed.write_ptr_after !== observed.write_ptr_before + 4'd1) begin
                    error_count++;
                    $display("[SCB FAIL] Cycle %0d: wr_ptr did not increment (%0d -> %0d)",
                             cycle_count, observed.write_ptr_before, observed.write_ptr_after);
                end
            end else begin
                if (observed.write_en && observed.full_before &&
                    observed.write_ptr_after === observed.write_ptr_before)
                    $display("[INFO] Cycle %0d: overflow write blocked at FULL (wr_ptr frozen at %0d)",
                             cycle_count, observed.write_ptr_after);
                if (observed.write_ptr_after !== observed.write_ptr_before) begin
                    error_count++;
                    $display("[SCB FAIL] Cycle %0d: wr_ptr changed unexpectedly (%0d -> %0d, wr=%0b full_before=%0b)",
                             cycle_count, observed.write_ptr_before, observed.write_ptr_after,
                             observed.write_en, observed.full_before);
                end
            end

            // Read check (accepted only when !empty_before)
            if (observed.read_en && !observed.empty_before) begin
                expected_data = expected_queue.pop_front();
                if (observed.read_ptr_after !== observed.read_ptr_before + 4'd1) begin
                    error_count++;
                    $display("[SCB FAIL] Cycle %0d: rd_ptr did not increment (%0d -> %0d)",
                             cycle_count, observed.read_ptr_before, observed.read_ptr_after);
                end
                if (observed.read_data_after !== expected_data) begin
                    error_count++;
                    $display("[SCB FAIL] Cycle %0d: rdata mismatch exp=0x%02h got=0x%02h",
                             cycle_count, expected_data, observed.read_data_after);
                end
            end else begin
                if (observed.read_en && observed.empty_before &&
                    observed.read_ptr_after === observed.read_ptr_before)
                    $display("[INFO] Cycle %0d: underflow read blocked at EMPTY (rd_ptr frozen at %0d)",
                             cycle_count, observed.read_ptr_after);
                if (observed.read_ptr_after !== observed.read_ptr_before) begin
                    error_count++;
                    $display("[SCB FAIL] Cycle %0d: rd_ptr changed unexpectedly (%0d -> %0d, rd=%0b empty_before=%0b)",
                             cycle_count, observed.read_ptr_before, observed.read_ptr_after,
                             observed.read_en, observed.empty_before);
                end
                if (observed.read_data_after !== observed.read_data_before) begin
                    error_count++;
                    $display("[SCB FAIL] Cycle %0d: rdata changed unexpectedly (0x%02h -> 0x%02h)",
                             cycle_count, observed.read_data_before, observed.read_data_after);
                end
            end

            // Occupancy flag checks
            if (observed.empty_after !== (expected_queue.size() == 0)) begin
                error_count++;
                $display("[SCB FAIL] Cycle %0d: empty mismatch (got=%0b, q_size=%0d)",
                         cycle_count, observed.empty_after, expected_queue.size());
            end
            if (observed.full_after !== (expected_queue.size() == 8)) begin
                error_count++;
                $display("[SCB FAIL] Cycle %0d: full mismatch (got=%0b, q_size=%0d)",
                         cycle_count, observed.full_after, expected_queue.size());
            end
        end
    endtask
endclass
