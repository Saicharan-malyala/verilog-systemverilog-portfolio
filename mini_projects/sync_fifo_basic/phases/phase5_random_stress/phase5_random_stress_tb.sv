// -----------------------------------------------------------------------------
// phases/phase5_random_stress/phase5_random_stress_tb.sv
// Phase 5 — Random & Stress Verification (Cases 29–31) for Counter FIFO (8x8)
// Uses $urandom_range(max, min) with an inline reference queue.
// Checks every accepted read, count, full/empty flag, and data_out hold.
// -----------------------------------------------------------------------------
`timescale 1ns/1ps

module phase5_random_stress_tb;
    localparam int DATA_WIDTH = 8;
    localparam int DEPTH      = 8;

    logic                  clk, rst_n;
    logic                  wr_en, rd_en;
    logic [DATA_WIDTH-1:0] data_in;
    logic [DATA_WIDTH-1:0] data_out;
    logic                  full, empty;

    int         errors   = 0;
    int         wr_acc   = 0;
    int         rd_acc   = 0;
    int         ovf_blk  = 0;
    int         udf_blk  = 0;
    int         resets   = 0;
    logic [7:0] ref_q[$];
    logic [7:0] prev_out = 8'd0;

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

    task automatic do_reset(input string label);
        @(negedge clk);
        wr_en   = 1'b0;
        rd_en   = 1'b0;
        data_in = 8'd0;
        rst_n   = 1'b0;
        ref_q.delete();
        prev_out = 8'd0;
        #1;
        if (DUT.count !== '0 || full !== 1'b0 || empty !== 1'b1 || data_out !== 8'd0) begin
            $display("[FAIL] %s: async reset mismatch cnt=%0d full=%b empty=%b out=%0d",
                     label, DUT.count, full, empty, data_out);
            errors++;
        end
        repeat (2) @(posedge clk);
        @(negedge clk);
        rst_n = 1'b1;
        #1;
        resets++;
    endtask

    task automatic rand_step(
        input logic       i_wr,
        input logic       i_rd,
        input logic [7:0] i_data,
        input int         cyc_id
    );
        logic       pre_full, pre_empty;
        logic       do_wr, do_rd;
        logic [7:0] exp_out;

        @(negedge clk);
        wr_en     = i_wr;
        rd_en     = i_rd;
        data_in   = i_data;
        pre_full  = full;
        pre_empty = empty;
        do_wr     = i_wr && !pre_full;
        do_rd     = i_rd && !pre_empty;

        if (i_wr && pre_full)  ovf_blk++;
        if (i_rd && pre_empty) udf_blk++;

        if (do_rd) begin
            exp_out = ref_q.pop_front();
            rd_acc++;
        end else begin
            exp_out = prev_out;
        end

        if (do_wr) begin
            ref_q.push_back(i_data);
            wr_acc++;
        end

        @(posedge clk);
        #1;

        if (DUT.count !== ref_q.size()) begin
            $display("[FAIL] cyc=%0d: count exp=%0d got=%0d", cyc_id, ref_q.size(), DUT.count);
            errors++;
        end
        if (full !== (ref_q.size() == DEPTH)) begin
            $display("[FAIL] cyc=%0d: full exp=%0b got=%0b", cyc_id, (ref_q.size() == DEPTH), full);
            errors++;
        end
        if (empty !== (ref_q.size() == 0)) begin
            $display("[FAIL] cyc=%0d: empty exp=%0b got=%0b", cyc_id, (ref_q.size() == 0), empty);
            errors++;
        end
        if (data_out !== exp_out) begin
            $display("[FAIL] cyc=%0d: data_out exp=%0d got=%0d (do_rd=%0b)",
                     cyc_id, exp_out, data_out, do_rd);
            errors++;
        end
        prev_out = data_out;
    endtask

    initial begin
        logic [31:0] dummy;
        logic        r_wr, r_rd;
        logic [7:0]  r_data;

        dummy = $urandom(32'h2026_0005); // Fixed seed for repeatable runs
        rst_n = 1'b1;
        do_reset("initial reset");

        // CASE 29: Random read/write operations (100 cycles)
        $display("\nCASE 29: Random read/write operations (100 cycles)");
        for (int c = 0; c < 100; c++) begin
            r_wr   = $urandom_range(1, 0);
            r_rd   = $urandom_range(1, 0);
            r_data = $urandom_range(255, 0);
            rand_step(r_wr, r_rd, r_data, c);
        end

        // CASE 30: Long-duration stress test (500 cycles, mixed bias to hit FULL & EMPTY)
        $display("\nCASE 30: Long-duration stress test (500 cycles)");
        for (int c = 100; c < 600; c++) begin
            if (c < 250) begin
                // Write-heavy burst to exercise FULL & overflow blocks
                r_wr = ($urandom_range(99, 0) < 75);
                r_rd = ($urandom_range(99, 0) < 35);
            end else if (c < 400) begin
                // Read-heavy burst to exercise EMPTY & underflow blocks
                r_wr = ($urandom_range(99, 0) < 35);
                r_rd = ($urandom_range(99, 0) < 75);
            end else begin
                // Balanced traffic
                r_wr = $urandom_range(1, 0);
                r_rd = $urandom_range(1, 0);
            end
            r_data = $urandom_range(255, 0);
            rand_step(r_wr, r_rd, r_data, c);
        end

        // CASE 31: Random reset during active operation (200 cycles)
        $display("\nCASE 31: Random reset during active operation (200 cycles)");
        for (int c = 600; c < 800; c++) begin
            if ($urandom_range(99, 0) < 5) begin
                do_reset("CASE 31 mid-op random reset");
            end else begin
                r_wr   = $urandom_range(1, 0);
                r_rd   = $urandom_range(1, 0);
                r_data = $urandom_range(255, 0);
                rand_step(r_wr, r_rd, r_data, c);
            end
        end

        $display("\nSummary: wr_acc=%0d rd_acc=%0d ovf_blk=%0d udf_blk=%0d resets=%0d",
                 wr_acc, rd_acc, ovf_blk, udf_blk, resets);
        if (errors == 0)
            $display("PHASE 5 RESULT: PASS (0 errors) — Cases 29–31 verified.");
        else
            $display("PHASE 5 RESULT: FAIL (%0d errors)", errors);
        $finish;
    end
endmodule
