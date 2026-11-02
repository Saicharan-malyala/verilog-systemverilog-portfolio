`timescale 1ns/1ps
module d_ff (
    input  clk, d,
    output reg q
);
    initial q = 1'b0;
    always @(posedge clk) begin
        q <= d;
    end
endmodule
