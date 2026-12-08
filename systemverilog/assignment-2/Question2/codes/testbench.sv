module tb_counter;
    counter_if sig ();
    counter_4b_sync dut (sig);
    logic [3:0] expected;

    initial begin
        sig.clock  = 0;
        sig.reset  = 0;
        sig.enable = 0;
        expected   = 0;
        sig.reset  = 1;
        #5 sig.clock = 1;
        #1;
        if (sig.count === 0) $display("PASS: Reset");
        else $display("FAIL: Reset");

        sig.clock  = 0;
        sig.reset  = 0;
        sig.enable = 1;

        repeat (18) begin
            #5 sig.clock = 1;
            expected = expected + 1'b1;
            #1;
            if (sig.count === expected) $display("PASS: Count = %0d", sig.count);
            else $display("FAIL: Actual = %0d Expected = %0d", sig.count, expected);
            #4 sig.clock = 0;
        end

        sig.enable = 0;
        repeat (3) begin
            #5 sig.clock = 1;
            #1;
            if (sig.count === expected) $display("PASS: Hold = %0d", sig.count);
            else $display("FAIL: Hold");
            #4 sig.clock = 0;
        end
        $display("Simulation completed");
        $finish;
    end
endmodule
