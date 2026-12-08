interface counter_if;
    bit clock;
    bit reset;
    bit enable;
    logic [3:0] count;

    modport dut(input clock, reset, enable, output count);
    modport tb(input count, output clock, reset, enable);
endinterface

module counter_4b_sync (
    counter_if.dut sig
);
    always_ff @(posedge sig.clock) begin
        if (sig.reset) sig.count <= 4'b0000;
        else if (sig.enable) sig.count <= sig.count + 1'b1;
    end
endmodule
