module tb_shift;
    shift_if sig ();
    shift_register dut (sig);
    logic [3:0] expected;
    task check;
        @(sig.cb);
        #1;
        if (sig.parallel_out === expected) $display("PASS: Output=%b", sig.parallel_out);
        else $display("FAIL: Actual=%b Expected=%b", sig.parallel_out, expected);
    endtask
    initial begin
        sig.clock = 0;
        expected  = 0;
        sig.cb.reset <= 1;
        sig.cb.enable <= 0;
        sig.cb.serial_in <= 0;
        repeat (2) @(sig.cb);
        #1;
        check();
        sig.cb.reset <= 0;
        sig.cb.enable <= 1;
        sig.cb.serial_in <= 1;
        expected = {expected[2:0], 1'b1};
        check();
        sig.cb.serial_in <= 0;
        expected = {expected[2:0], 1'b0};
        check();
        sig.cb.serial_in <= 1;
        expected = {expected[2:0], 1'b1};
        check();
        sig.cb.serial_in <= 1;
        expected = {expected[2:0], 1'b1};
        check();
        sig.cb.enable <= 0;
        sig.cb.serial_in <= 0;
        check();
        $finish;
    end
    always #5 sig.clock = ~sig.clock;
endmodule
