module tb_adder_if;
    adder_if add_bus ();
    adder_4_bit dut (add_bus);
    reg [4:0] expected;
    initial begin
        add_bus.a = 0;
        add_bus.b = 0;
        repeat (16) begin
            add_bus.a = $random;
            add_bus.b = $random;
            #5;
            expected = add_bus.a + add_bus.b;
            if (add_bus.sum === expected)
                $display("PASS: a=%0d b=%0d sum=%0d expected=%0d", add_bus.a, add_bus.b, add_bus.sum, expected);
            else
                $display("FAIL: a=%0d b=%0d sum=%0d expected=%0d", add_bus.a, add_bus.b, add_bus.sum, expected);
        end
        $display("Simulation completed");
        $finish;
    end
endmodule
