`timescale 1ns/1ps
module sipo4 (
    input  clk, rst, sin,
    output reg [3:0] q
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 4'b0000;
        else
            q <= {q[2:0], sin};
    end
endmodule
