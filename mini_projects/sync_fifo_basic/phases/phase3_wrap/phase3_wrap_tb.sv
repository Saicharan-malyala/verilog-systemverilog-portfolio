// -----------------------------------------------------------------------------
// phases/phase3_wrap/phase3_wrap_tb.sv
// Phase 3 — Pointer Wrap-Around Verification (Cases 20–23) for Counter FIFO (8x8)
// -----------------------------------------------------------------------------
`timescale 1ns/1ps

module phase3_wrap_tb;
    localparam int DATA_WIDTH = 8;
    localparam int DEPTH      = 8;

    logic                  clk, rst_n;
    logic                  wr_en, rd_en;
    logic [DATA_WIDTH-1:0] data_in;
    logic [DATA_WIDTH-1:0] data_out;
    logic                  full, empty;

    int errors = 0;

    sync_fifo_basic #(
        .DATA_WIDTH(DATA_WIDTH),
        .DEPTH(DEPTH)
    ) DUT (
        .clk      (clk),
        .rst_n    (rst_n),
        .wr_en    (wr_en),
        .rd_en    (rd_en),
        .data_in  (data_in),
        .data_out (data_out),
        .full     (full),
        .empty    (empty)
    );

    initial clk = 1'b0;
    always #5 clk = ~clk;

    task automatic step_cycle(
        input logic       i_wr,
        input logic       i_rd,
        input logic [7:0] i_data
    );
        @(negedge clk);
        wr_en   = i_wr;
        rd_en   = i_rd;
        data_in = i_data;
        @(posedge clk);
        #1;
    endtask

    task automatic do_reset();
        rst_n   = 1'b0;
        wr_en   = 1'b0;
        rd_en   = 1'b0;
        data_in = 8'd0;
        repeat (2) @(posedge clk);
        @(negedge clk);
        rst_n = 1'b1;
        #1;
    endtask

    initial begin
        int wr_wraps;
        int rd_wraps;
        logic [2:0] prev_wr, prev_rd;
        logic [7:0] next_val;

        $monitor("T=%0t | wr=%b rd=%b in=%0d out=%0d | cnt=%0d wr_p=%0d rd_p=%0d full=%b empty=%b",
                 $time, wr_en, rd_en, data_in, data_out,
                 DUT.count, DUT.wr_ptr, DUT.rd_ptr, full, empty);

        do_reset();

        // ---------------------------------------------------------------------
        // CASE 20 & 21: Single write pointer wrap (7 -> 0) and read wrap (7 -> 0)
        // ---------------------------------------------------------------------
        $display("\nCASE 20 & 21: Single wr_ptr & rd_ptr wrap-around (7 -> 0)");
        for (int i = 0; i < DEPTH; i++)
            step_cycle(1, 0, 8'd10 + i);
        if (DUT.wr_ptr !== 3'd0 || full !== 1'b1) begin
            $display("[FAIL] CASE 20: expected wr_ptr=0 full=1 after 8 writes, got wr_ptr=%0d full=%b",
                     DUT.wr_ptr, full);
            errors++;
        end else begin
            $display("[PASS] CASE 20: wr_ptr wrapped cleanly 7 -> 0 at FULL");
        end

        for (int i = 0; i < DEPTH; i++) begin
            step_cycle(0, 1, 8'd0);
            if (data_out !== (8'd10 + i)) begin
                $display("[FAIL] CASE 21: exp out=%0d got out=%0d", 8'd10 + i, data_out);
                errors++;
            end
        end
        if (DUT.rd_ptr !== 3'd0 || empty !== 1'b1) begin
            $display("[FAIL] CASE 21: expected rd_ptr=0 empty=1 after 8 reads, got rd_ptr=%0d empty=%b",
                     DUT.rd_ptr, empty);
            errors++;
        end else begin
            $display("[PASS] CASE 21: rd_ptr wrapped cleanly 7 -> 0 at EMPTY");
        end

        // ---------------------------------------------------------------------
        // CASE 22 & 23: Multiple write & read pointer wrap-arounds (5 full laps)
        // ---------------------------------------------------------------------
        $display("\nCASE 22 & 23: Multiple wr_ptr & rd_ptr wraps (5 laps = 40 items)");
        $monitor("T=%0t | wr=%b rd=%b in=%0d out=%0d | cnt=%0d wr_p=%0d rd_p=%0d full=%b empty=%b",
                 $time, wr_en, rd_en, data_in, data_out,
                 DUT.count, DUT.wr_ptr, DUT.rd_ptr, full, empty);

        do_reset();
        wr_wraps = 0;
        rd_wraps = 0;
        next_val = 8'd1;

        for (int lap = 0; lap < 5; lap++) begin
            // Write 4 items, read 4 items, repeat to push pointers across 7->0 repeatedly
            for (int half = 0; half < 2; half++) begin
                for (int k = 0; k < 4; k++) begin
                    prev_wr = DUT.wr_ptr;
                    step_cycle(1, 0, next_val + k);
                    if (prev_wr == 3'd7 && DUT.wr_ptr == 3'd0) wr_wraps++;
                end
                for (int k = 0; k < 4; k++) begin
                    prev_rd = DUT.rd_ptr;
                    step_cycle(0, 1, 8'd0);
                    if (data_out !== (next_val + k)) begin
                        $display("[FAIL] lap=%0d half=%0d k=%0d: exp=%0d got=%0d",
                                 lap, half, k, next_val + k, data_out);
                        errors++;
                    end
                    if (prev_rd == 3'd7 && DUT.rd_ptr == 3'd0) rd_wraps++;
                end
                next_val = next_val + 8'd4;
            end
        end

        if (wr_wraps !== 5 || rd_wraps !== 5) begin
            $display("[FAIL] CASE 22/23: expected 5 wr_wraps & 5 rd_wraps, got %0d / %0d",
                     wr_wraps, rd_wraps);
            errors++;
        end else begin
            $display("[PASS] CASE 22: %0d write wraps verified", wr_wraps);
            $display("[PASS] CASE 23: %0d read wraps verified", rd_wraps);
        end

        #20;
        if (errors == 0)
            $display("\nPHASE 3 RESULT: PASS (0 errors) — Cases 20–23 verified.");
        else
            $display("\nPHASE 3 RESULT: FAIL (%0d errors)", errors);
        $finish;
    end
endmodule
