// -----------------------------------------------------------------------------
// phases/phase2b_boundary/phase2b_boundary_tb.sv
// Phase 2b — Boundary Condition Verification (Cases 12–19) for Counter FIFO (8x8)
// Acceptance logic: {wr_en && !full, rd_en && !empty}
//   - At FULL  with wr=1, rd=1 -> read accepted, write blocked, count - 1
//   - At EMPTY with wr=1, rd=1 -> write accepted, read blocked, count + 1
// -----------------------------------------------------------------------------
`timescale 1ns/1ps

module phase2b_boundary_tb;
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

    task automatic expect_state(
        input string     label,
        input int        exp_cnt,
        input logic      exp_full,
        input logic      exp_empty
    );
        if (DUT.count !== exp_cnt || full !== exp_full || empty !== exp_empty) begin
            $display("[FAIL] %s: exp(cnt=%0d full=%b empty=%b) got(cnt=%0d full=%b empty=%b)",
                     label, exp_cnt, exp_full, exp_empty, DUT.count, full, empty);
            errors++;
        end
    endtask

    task automatic expect_out(input string label, input logic [7:0] exp_data);
        if (data_out !== exp_data) begin
            $display("[FAIL] %s: exp out=%0d got out=%0d", label, exp_data, data_out);
            errors++;
        end
    endtask

    initial begin
        logic [7:0] held_out;
        logic [2:0] saved_wr_p;
        logic [2:0] saved_rd_p;

        $monitor("T=%0t | wr=%b rd=%b in=%0d out=%0d | cnt=%0d wr_p=%0d rd_p=%0d full=%b empty=%b",
                 $time, wr_en, rd_en, data_in, data_out,
                 DUT.count, DUT.wr_ptr, DUT.rd_ptr, full, empty);

        do_reset();

        // CASE 12: Write exactly DEPTH (8) elements
        $display("\nCASE 12: Write exactly DEPTH elements");
        for (int i = 0; i < DEPTH; i++) begin
            step_cycle(1, 0, 8'd1 + i);
            expect_state("CASE 12 write", i + 1, (i == DEPTH - 1), 1'b0);
        end
        $display("[INFO] CASE 12 done: full=%b cnt=%0d", full, DUT.count);

        // CASE 13: Read exactly DEPTH (8) elements
        $display("\nCASE 13: Read exactly DEPTH elements");
        for (int i = 0; i < DEPTH; i++) begin
            step_cycle(0, 1, 8'd0);
            expect_out("CASE 13 read", 8'd1 + i);
            expect_state("CASE 13 count", DEPTH - 1 - i, 1'b0, (i == DEPTH - 1));
        end
        $display("[INFO] CASE 13 done: empty=%b cnt=%0d", empty, DUT.count);

        // CASE 14: Write and read one element repeatedly
        $display("\nCASE 14: Repeated single-element write/read");
        for (int v = 10; v <= 50; v += 10) begin
            step_cycle(1, 0, v[7:0]);
            expect_state("CASE 14 after wr", 1, 1'b0, 1'b0);
            step_cycle(0, 1, 8'd0);
            expect_out("CASE 14 after rd", v[7:0]);
            expect_state("CASE 14 empty", 0, 1'b0, 1'b1);
        end

        // CASE 15: Alternating read and write
        $display("\nCASE 15: Alternating read and write");
        step_cycle(1, 0, 8'd10);
        step_cycle(1, 0, 8'd20);
        step_cycle(0, 1, 8'd0); expect_out("CASE 15 rd 10", 8'd10);
        step_cycle(1, 0, 8'd30);
        step_cycle(0, 1, 8'd0); expect_out("CASE 15 rd 20", 8'd20);
        step_cycle(0, 1, 8'd0); expect_out("CASE 15 rd 30", 8'd30);
        expect_state("CASE 15 final", 0, 1'b0, 1'b1);

        // CASE 16: Simultaneous R/W when count = 1
        $display("\nCASE 16: Simultaneous R/W when count = 1");
        $monitor("T=%0t | wr=%b rd=%b in=%0d out=%0d | cnt=%0d wr_p=%0d rd_p=%0d full=%b empty=%b",
                 $time, wr_en, rd_en, data_in, data_out,
                 DUT.count, DUT.wr_ptr, DUT.rd_ptr, full, empty);

        do_reset();
        step_cycle(1, 0, 8'd10);
        expect_state("CASE 16 setup", 1, 1'b0, 1'b0);
        step_cycle(1, 1, 8'd20);
        expect_out("CASE 16 rd 10", 8'd10);
        expect_state("CASE 16 cnt=1", 1, 1'b0, 1'b0);
        if (DUT.wr_ptr !== 3'd2 || DUT.rd_ptr !== 3'd1) begin
            $display("[FAIL] CASE 16 ptrs: exp wr=2 rd=1, got wr=%0d rd=%0d", DUT.wr_ptr, DUT.rd_ptr);
            errors++;
        end
        step_cycle(0, 1, 8'd0);
        expect_out("CASE 16 rd 20", 8'd20);
        expect_state("CASE 16 drained", 0, 1'b0, 1'b1);

        // CASE 17: Simultaneous R/W when count = DEPTH - 1 (7)
        $display("\nCASE 17: Simultaneous R/W when count = DEPTH - 1");
        $monitor("T=%0t | wr=%b rd=%b in=%0d out=%0d | cnt=%0d wr_p=%0d rd_p=%0d full=%b empty=%b",
                 $time, wr_en, rd_en, data_in, data_out,
                 DUT.count, DUT.wr_ptr, DUT.rd_ptr, full, empty);

        do_reset();
        for (int i = 0; i < DEPTH - 1; i++)
            step_cycle(1, 0, 8'd100 + i);
        expect_state("CASE 17 setup", DEPTH - 1, 1'b0, 1'b0);
        step_cycle(1, 1, 8'd200);
        expect_out("CASE 17 rd 100", 8'd100);
        expect_state("CASE 17 cnt=DEPTH-1", DEPTH - 1, 1'b0, 1'b0);

        // CASE 18: Simultaneous R/W when FULL (read accepted, write blocked)
        $display("\nCASE 18: Simultaneous R/W when FULL");
        $monitor("T=%0t | wr=%b rd=%b in=%0d out=%0d | cnt=%0d wr_p=%0d rd_p=%0d full=%b empty=%b",
                 $time, wr_en, rd_en, data_in, data_out,
                 DUT.count, DUT.wr_ptr, DUT.rd_ptr, full, empty);

        do_reset();
        for (int i = 0; i < DEPTH; i++)
            step_cycle(1, 0, 8'd10 + i);
        expect_state("CASE 18 setup FULL", DEPTH, 1'b1, 1'b0);
        saved_wr_p = DUT.wr_ptr;
        step_cycle(1, 1, 8'd255); // write 255 MUST be blocked
        expect_out("CASE 18 rd 10", 8'd10);
        expect_state("CASE 18 cnt=DEPTH-1", DEPTH - 1, 1'b0, 1'b0);
        if (DUT.wr_ptr !== saved_wr_p) begin
            $display("[FAIL] CASE 18: wr_ptr moved while FULL (exp %0d got %0d)", saved_wr_p, DUT.wr_ptr);
            errors++;
        end
        // Verify blocked 255 never appears in remaining entries
        for (int i = 1; i < DEPTH; i++) begin
            step_cycle(0, 1, 8'd0);
            expect_out("CASE 18 drain", 8'd10 + i);
        end
        expect_state("CASE 18 drained", 0, 1'b0, 1'b1);

        // CASE 19: Simultaneous R/W when EMPTY (write accepted, read blocked)
        $display("\nCASE 19: Simultaneous R/W when EMPTY");
        $monitor("T=%0t | wr=%b rd=%b in=%0d out=%0d | cnt=%0d wr_p=%0d rd_p=%0d full=%b empty=%b",
                 $time, wr_en, rd_en, data_in, data_out,
                 DUT.count, DUT.wr_ptr, DUT.rd_ptr, full, empty);

        do_reset();
        expect_state("CASE 19 setup EMPTY", 0, 1'b0, 1'b1);
        held_out   = data_out;
        saved_rd_p = DUT.rd_ptr;
        step_cycle(1, 1, 8'd77); // read MUST be blocked, write 77 accepted
        expect_out("CASE 19 out held", held_out);
        expect_state("CASE 19 cnt=1", 1, 1'b0, 1'b0);
        if (DUT.rd_ptr !== saved_rd_p) begin
            $display("[FAIL] CASE 19: rd_ptr moved while EMPTY (exp %0d got %0d)", saved_rd_p, DUT.rd_ptr);
            errors++;
        end
        step_cycle(0, 1, 8'd0);
        expect_out("CASE 19 read back 77", 8'd77);
        expect_state("CASE 19 drained", 0, 1'b0, 1'b1);

        #20;
        if (errors == 0)
            $display("\nPHASE 2B RESULT: PASS (0 errors) — Cases 12–19 verified.");
        else
            $display("\nPHASE 2B RESULT: FAIL (%0d errors)", errors);
        $finish;
    end
endmodule
