module tb_updown;
    updown_if sig ();
    updown_counter dut (sig);
    logic [3:0] expected;
    task check(input logic [3:0] exp);
        @(sig.cb);
        #1;
        if (sig.count === exp) $display("PASS: Count=%0d", sig.count);
        else $display("FAIL: Actual=%0d Expected=%0d", sig.count, exp);
    endtask
    initial begin
        sig.clock = 0;
        expected  = 0;
        sig.cb.reset <= 1;
        sig.cb.enable <= 0;
        sig.cb.direction <= 1;
        repeat (2) @(sig.cb);
        #1;
        check(0);
        sig.cb.reset <= 0;
        sig.cb.enable <= 1;
        sig.cb.direction <= 1;
        @(sig.cb);
        repeat (5) begin
            expected = expected + 1;
            check(expected);
        end
        sig.cb.direction <= 0;
        @(sig.cb);
        repeat (3) begin
            expected = expected - 1;
            check(expected);
        end
        sig.cb.enable <= 0;
        @(sig.cb);
        repeat (3) check(expected);
        sig.cb.reset <= 1;
        @(sig.cb);
        check(0);
        $finish;
    end
    always #5 sig.clock = ~sig.clock;
endmodule
