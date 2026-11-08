`timescale 1ns/1ps
module siso4 (
    input  clk, rst, sin,
    output sout
);
    reg [3:0] sr;
    always @(posedge clk or posedge rst) begin
        if (rst)
            sr <= 4'b0000;
        else
            sr <= {sr[2:0], sin};
    end
    assign sout = sr[3];
endmodule
