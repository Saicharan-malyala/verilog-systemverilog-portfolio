module tb_register;
    counter_8reg sig();
    register_8bit dut(sig);
    logic [7:0] expected;
    initial begin
        sig.clock = 0;
        expected = 0;
        sig.cb.reset <= 1;
        sig.cb.in <= 8'h00;
        repeat(2) @(sig.cb);
        #1;
        if (sig.out === 8'h00) $display("PASS: Synchronous Reset");
        else $display("FAIL: Reset Actual=%h", sig.out);

        sig.cb.reset <= 0;
        sig.cb.in <= 8'hA5;
        repeat(2) @(sig.cb);
        #1;
        expected = 8'hA5;
        if (sig.out === expected) $display("PASS: Data Storage = %h", sig.out);
        else $display("FAIL: Actual=%h Expected=%h", sig.out, expected);

        sig.cb.in <= 8'h3C;
        repeat(2) @(sig.cb);
        #1;
        expected = 8'h3C;
        if (sig.out === expected) $display("PASS: Data Storage = %h", sig.out);
        else $display("FAIL: Actual=%h Expected=%h", sig.out, expected);

        sig.cb.in <= 8'hF0;
        repeat(2) @(sig.cb);
        #1;
        expected = 8'hF0;
        if (sig.out === expected) $display("PASS: Data Storage = %h", sig.out);
        else $display("FAIL: Actual=%h Expected=%h", sig.out, expected);

        sig.cb.reset <= 1;
        repeat(2) @(sig.cb);
        #1;
        if (sig.out === 8'h00) $display("PASS: Reset During Operation");
        else $display("FAIL: Reset Actual=%h", sig.out);
        $finish;
    end
    always #5 sig.clock = ~sig.clock;
endmodule
