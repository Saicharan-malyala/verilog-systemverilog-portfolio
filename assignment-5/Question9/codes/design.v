`timescale 1ns/1ps
module t_ff (
    input  clk, t,
    output reg q
);
    initial q = 1'b0;
    always @(posedge clk) begin
        if (t == 1'b1)
            q <= ~q;
        else
            q <= q;
    end
endmodule
