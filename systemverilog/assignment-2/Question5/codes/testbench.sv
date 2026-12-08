module skew_tb;
    counter_sk sig();
    counter_4b_up dut(sig);
    logic [3:0] expected;
    initial begin
        sig.clock = 0;
        sig.cb.reset <= 1;
        sig.cb.enable <= 0;
        expected = 0;
        @(sig.cb);
        @(sig.cb);
        #1;
        if (sig.count === 0) $display("PASS: Reset");
        else $display("FAIL: Reset");
        sig.cb.reset <= 0;
        sig.cb.enable <= 1;
        @(sig.cb);
        #3;
        repeat(10) begin
            @(sig.cb);
            #3;
            expected = expected + 1'b1;
            if (sig.count === expected) $display("PASS: Count = %0d", sig.count);
            else $display("FAIL: Actual = %0d Expected = %0d", sig.count, expected);
        end
        sig.cb.enable <= 0;
        @(sig.cb);
        #3;
        expected = expected + 1'b1;
        if (sig.count === expected) $display("PASS: Final Count = %0d", sig.count);
        else $display("FAIL: Actual = %0d Expected = %0d", sig.count, expected);
        repeat(3) begin
            @(sig.cb);
            #3;
            if (sig.count === expected) $display("PASS: Hold = %0d", sig.count);
            else $display("FAIL: Hold: Actual = %0d Expected = %0d", sig.count, expected);
        end
        $display("Simulation completed");
        $finish;
    end
    always #5 sig.clock = ~sig.clock;
endmodule
