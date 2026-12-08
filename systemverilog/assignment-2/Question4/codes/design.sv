interface counter_8reg;
    bit clock;
    bit reset;
    logic [7:0] in;
    logic [7:0] out;
    clocking cb @(posedge clock);
        default input #1step output #0;
        output reset, in;
        input out;
    endclocking
endinterface

module register_8bit(counter_8reg sig);
    always_ff @(posedge sig.clock) begin
        if (sig.reset)
            sig.out <= 8'b00000000;
        else
            sig.out <= sig.in;
    end
endmodule
