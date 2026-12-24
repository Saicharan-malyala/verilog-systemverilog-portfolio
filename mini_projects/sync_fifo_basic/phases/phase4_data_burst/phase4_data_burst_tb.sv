// -----------------------------------------------------------------------------
// phases/phase4_data_burst/phase4_data_burst_tb.sv
// Phase 4 — Data Patterns & Burst Verification (Cases 24–28) for Counter FIFO (8x8)
// -----------------------------------------------------------------------------
`timescale 1ns/1ps

module phase4_data_burst_tb;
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

    task automatic burst_check(input string label, input logic [7:0] vec [0:7]);
        for (int i = 0; i < DEPTH; i++)
            step_cycle(1, 0, vec[i]);
        if (full !== 1'b1 || DUT.count !== DEPTH) begin
            $display("[FAIL] %s write burst: expected full=1 cnt=%0d, got full=%b cnt=%0d",
                     label, DEPTH, full, DUT.count);
            errors++;
        end
        for (int i = 0; i < DEPTH; i++) begin
            step_cycle(0, 1, 8'd0);
            if (data_out !== vec[i]) begin
                $display("[FAIL] %s idx=%0d: exp=0x%02h got=0x%02h", label, i, vec[i], data_out);
                errors++;
            end
        end
        if (empty !== 1'b1 || DUT.count !== 0) begin
            $display("[FAIL] %s read burst: expected empty=1 cnt=0, got empty=%b cnt=%0d",
                     label, empty, DUT.count);
            errors++;
        end else begin
            $display("[PASS] %s", label);
        end
    endtask

    initial begin
        logic [7:0] patterns [0:7];
        logic [7:0] ramp_up  [0:7];
        logic [7:0] ramp_dn  [0:7];
        logic [7:0] repeats  [0:5];
        logic [31:0] dummy;

        dummy = $urandom(32'h2026_0004);
        do_reset();

        // CASE 24: Data patterns (0x00, 0xFF, 0xAA, 0x55, random samples)
        $display("\nCASE 24: Data patterns");
        patterns = '{8'h00, 8'hFF, 8'hAA, 8'h55, 8'hA5, 8'h5A, 8'h0F, 8'hF0};
        burst_check("CASE 24 bit patterns", patterns);

        for (int i = 0; i < DEPTH; i++) ramp_up[i] = 8'd10 * i;
        burst_check("CASE 24 ramp up", ramp_up);

        for (int i = 0; i < DEPTH; i++) ramp_dn[i] = 8'd70 - 8'd10 * i;
        burst_check("CASE 24 ramp down", ramp_dn);

        for (int i = 0; i < DEPTH; i++) patterns[i] = $urandom_range(255, 0);
        burst_check("CASE 24 random sample", patterns);

        // CASE 25: Repeated identical data (10, 10, 10, 20, 20, 30)
        $display("\nCASE 25: Repeated identical data");
        repeats = '{8'd10, 8'd10, 8'd10, 8'd20, 8'd20, 8'd30};
        for (int i = 0; i < 6; i++)
            step_cycle(1, 0, repeats[i]);
        for (int i = 0; i < 6; i++) begin
            step_cycle(0, 1, 8'd0);
            if (data_out !== repeats[i]) begin
                $display("[FAIL] CASE 25 idx=%0d: exp=%0d got=%0d", i, repeats[i], data_out);
                errors++;
            end
        end
        if (empty === 1'b1)
            $display("[PASS] CASE 25 repeated values (10,10,10,20,20,30)");

        // CASE 26: Minimum (0) and Maximum (255) data values
        $display("\nCASE 26: Min (0) and Max (255) data values");
        step_cycle(1, 0, 8'd0);
        step_cycle(1, 0, 8'd255);
        step_cycle(0, 1, 8'd0);
        if (data_out !== 8'd0) begin
            $display("[FAIL] CASE 26 min: exp 0 got %0d", data_out);
            errors++;
        end
        step_cycle(0, 1, 8'd0);
        if (data_out !== 8'd255) begin
            $display("[FAIL] CASE 26 max: exp 255 got %0d", data_out);
            errors++;
        end else begin
            $display("[PASS] CASE 26 min=0 and max=255 verified");
        end

        // CASE 27 & 28: Back-to-back writes then back-to-back reads
        $display("\nCASE 27 & 28: Back-to-back writes and reads");
        for (int i = 0; i < DEPTH; i++) ramp_up[i] = 8'd128 + i;
        burst_check("CASE 27/28 back-to-back burst", ramp_up);

        #20;
        if (errors == 0)
            $display("\nPHASE 4 RESULT: PASS (0 errors) — Cases 24–28 verified.");
        else
            $display("\nPHASE 4 RESULT: FAIL (%0d errors)", errors);
        $finish;
    end
endmodule
