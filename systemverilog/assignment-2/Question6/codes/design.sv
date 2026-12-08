interface updown_if;
    bit clock;
    bit reset;
    bit enable;
    bit direction;
    logic [3:0] count;
    modport dut(
        input clock, reset, enable, direction,
        output count
    );
    modport tb(
        input count,
        output clock, reset, enable, direction
    );
    clocking cb @(posedge clock);
        default input #1step output #0;
        output reset, enable, direction;
        input count;
    endclocking
endinterface

module updown_counter(updown_if.dut sig);
    always_ff @(posedge sig.clock) begin
        if (sig.reset)
            sig.count <= 4'd0;
        else if (sig.enable) begin
            if (sig.direction)
                sig.count <= sig.count + 1'b1;
            else
                sig.count <= sig.count - 1'b1;
        end
    end
endmodule
