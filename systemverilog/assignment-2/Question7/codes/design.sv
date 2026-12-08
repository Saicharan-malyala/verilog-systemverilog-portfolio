interface shift_if;
    bit clock;
    bit reset;
    bit enable;
    bit serial_in;
    logic [3:0] parallel_out;

    modport dut(input clock, reset, enable, serial_in, output parallel_out);
    modport tb(input parallel_out, output clock, reset, enable, serial_in);

    clocking cb @(posedge clock);
        default input #1step output #0;
        output reset, enable, serial_in;
        input parallel_out;
    endclocking
endinterface

module shift_register (
    shift_if.dut sig
);
    always_ff @(posedge sig.clock) begin
        if (sig.reset) sig.parallel_out <= 4'b0000;
        else if (sig.enable) sig.parallel_out <= {sig.parallel_out[2:0], sig.serial_in};
    end
endmodule
