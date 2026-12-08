interface counter_sk;
    bit clock;
    bit reset;
    bit enable;
    logic [3:0] count;

    clocking cb @(posedge clock);
        default input #1step output #2ns;
        output reset, enable;
        input count;
    endclocking
endinterface

module counter_4b_up (counter_sk sig);
    always_ff @(posedge sig.clock) begin
        if (sig.reset) sig.count <= 4'b0000;
        else if (sig.enable) sig.count <= sig.count + 1'b1;
    end
endmodule
