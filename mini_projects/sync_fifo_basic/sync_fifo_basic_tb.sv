// -----------------------------------------------------------------------------
// sync_fifo_basic_tb.sv
// -----------------------------------------------------------------------------
`timescale 1ns/1ps

module sync_fifo_basic_tb;
    localparam int DEPTH = 8;

    logic       clk, rst_n;
    logic       wr_en, rd_en;
    logic [7:0] data_in;
    logic [7:0] data_out;
    logic       full, empty;

    sync_fifo_basic #(
        .DATA_WIDTH(8),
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

    initial begin
        $monitor("T=%0t | wr=%b rd=%b in=%0d out=%0d | cnt=%0d wr_p=%0d rd_p=%0d full=%b empty=%b",
                 $time, wr_en, rd_en, data_in, data_out,
                 DUT.count, DUT.wr_ptr, DUT.rd_ptr, full, empty);

        // Reset baseline
        rst_n   = 1'b0;
        wr_en   = 1'b0;
        rd_en   = 1'b0;
        data_in = 8'd0;
        repeat (2) @(posedge clk);
        @(negedge clk);
        rst_n = 1'b1;

        $display("\nCASE 1: NO OPERATION");
        step_cycle(0, 0, 8'd0);
        step_cycle(0, 0, 8'd0);

        $display("\nCASE 2: WRITE ONLY (3 entries: 10, 20, 30)");
        step_cycle(1, 0, 8'd10);
        step_cycle(1, 0, 8'd20);
        step_cycle(1, 0, 8'd30);

        $display("\nCASE 3: READ ONLY (2 entries: expect 10, 20)");
        step_cycle(0, 1, 8'd0);
        step_cycle(0, 1, 8'd0);

        $display("\nCASE 4: SIMULTANEOUS READ & WRITE (count stays 1)");
        step_cycle(1, 1, 8'd40);
        step_cycle(1, 1, 8'd50);

        $display("\nCASE 5: EMPTY CONDITION (drain remaining + extra reads)");
        repeat (3) step_cycle(0, 1, 8'd0);

        $display("\nCASE 6: FIFO FULL CONDITION (8 writes)");
        for (int i = 0; i < DEPTH; i++)
            step_cycle(1, 0, 8'd10 + i * 8'd10);

        $display("\nCASE 7: FIFO OVERFLOW PROTECTION (blocked write 200)");
        step_cycle(1, 0, 8'd200);

        $display("\nCASE 8: FIFO UNDERFLOW PROTECTION (9 reads on 8-deep FIFO)");
        repeat (DEPTH + 1) step_cycle(0, 1, 8'd0);

        #20;
        $display("\nBasic 8-case trace complete.");
        $finish;
    end
endmodule
