// -----------------------------------------------------------------------------
// phases/phase2a_reset/phase2a_reset_tb.sv
// Phase 2a — Reset Verification (Cases 9–11) for Counter FIFO (8x8)
// -----------------------------------------------------------------------------
`timescale 1ns/1ps

module phase2a_reset_tb;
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

    task automatic check_reset_state(input string label);
        if (DUT.count !== '0 || DUT.wr_ptr !== '0 || DUT.rd_ptr !== '0 ||
            full !== 1'b0 || empty !== 1'b1 || data_out !== 8'd0) begin
            $display("[FAIL] %s: cnt=%0d wr_p=%0d rd_p=%0d full=%b empty=%b out=%0d",
                     label, DUT.count, DUT.wr_ptr, DUT.rd_ptr, full, empty, data_out);
            errors++;
        end else begin
            $display("[PASS] %s: cnt=0 wr_p=0 rd_p=0 full=0 empty=1 out=0", label);
        end
    endtask

    task automatic apply_async_reset();
        @(negedge clk);
        wr_en = 1'b0;
        rd_en = 1'b0;
        rst_n = 1'b0;
        #1;
        check_reset_state("async assert check");
        repeat (2) @(posedge clk);
        @(negedge clk);
        rst_n = 1'b1;
        #1;
    endtask

    initial begin
        $monitor("T=%0t | wr=%b rd=%b in=%0d out=%0d | cnt=%0d wr_p=%0d rd_p=%0d full=%b empty=%b",
                 $time, wr_en, rd_en, data_in, data_out,
                 DUT.count, DUT.wr_ptr, DUT.rd_ptr, full, empty);

        // Initial reset
        rst_n   = 1'b0;
        wr_en   = 1'b0;
        rd_en   = 1'b0;
        data_in = 8'd0;
        repeat (2) @(posedge clk);
        @(negedge clk);
        rst_n = 1'b1;
        #1;

        // ---------------------------------------------------------------------
        // CASE 9: Reset during active FIFO operation
        // ---------------------------------------------------------------------
        $display("\nCASE 9: Reset during active operation");
        step_cycle(1, 0, 8'd11);
        step_cycle(1, 0, 8'd22);
        step_cycle(1, 0, 8'd33);
        step_cycle(1, 1, 8'd44); // active simultaneous R/W (count remains 3)
        if (DUT.count !== 3) begin
            $display("[FAIL] CASE 9 setup: expected count=3, got %0d", DUT.count);
            errors++;
        end
        // Assert reset while write & read enables are active
        @(negedge clk);
        wr_en   = 1'b1;
        rd_en   = 1'b1;
        data_in = 8'd99;
        rst_n   = 1'b0;
        #1;
        check_reset_state("CASE 9 reset during active op");
        @(posedge clk);
        #1;
        check_reset_state("CASE 9 held across posedge");
        @(negedge clk);
        wr_en = 1'b0;
        rd_en = 1'b0;
        rst_n = 1'b1;
        // Confirm normal post-reset operation
        step_cycle(1, 0, 8'd55);
        step_cycle(0, 1, 8'd0);
        if (data_out !== 8'd55 || empty !== 1'b1) begin
            $display("[FAIL] CASE 9 recovery: expected out=55 empty=1, got out=%0d empty=%b",
                     data_out, empty);
            errors++;
        end else begin
            $display("[PASS] CASE 9 post-reset write/read recovered (55)");
        end

        // ---------------------------------------------------------------------
        // CASE 10: Reset while FIFO is FULL
        // ---------------------------------------------------------------------
        $display("\nCASE 10: Reset while FIFO is FULL");
        for (int i = 0; i < DEPTH; i++) begin
            step_cycle(1, 0, 8'd10 + 8'd10 * i);
        end
        if (full !== 1'b1 || DUT.count !== DEPTH) begin
            $display("[FAIL] CASE 10 setup: expected FULL (count=%0d), got full=%b cnt=%0d",
                     DEPTH, full, DUT.count);
            errors++;
        end
        apply_async_reset();
        check_reset_state("CASE 10 reset from FULL");

        // ---------------------------------------------------------------------
        // CASE 11: Reset while FIFO holds partial data
        // ---------------------------------------------------------------------
        $display("\nCASE 11: Reset while FIFO holds partial data");
        step_cycle(1, 0, 8'd101);
        step_cycle(1, 0, 8'd102);
        step_cycle(1, 0, 8'd103);
        step_cycle(1, 0, 8'd104);
        if (DUT.count !== 4 || full !== 1'b0 || empty !== 1'b0) begin
            $display("[FAIL] CASE 11 setup: expected partial count=4, got cnt=%0d", DUT.count);
            errors++;
        end
        apply_async_reset();
        check_reset_state("CASE 11 reset from partial data");

        #20;
        if (errors == 0)
            $display("\nPHASE 2A RESULT: PASS (0 errors) — Cases 9–11 verified.");
        else
            $display("\nPHASE 2A RESULT: FAIL (%0d errors)", errors);
        $finish;
    end
endmodule
