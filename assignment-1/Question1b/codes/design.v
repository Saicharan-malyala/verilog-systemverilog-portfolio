`timescale 1ns/1ps
module demux1to4 (
    input  wire D,
    input  wire [1:0] S,
    output wire [3:0] Y
);
    assign Y = D ? (4'b0001 << S) : 4'b0000;
endmodule
