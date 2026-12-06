`timescale 1ns/1ps
module comparator4 (
    input  wire [3:0] A,
    input  wire [3:0] B,
    output wire GT,
    output wire LT,
    output wire EQ
);
    assign GT = (A > B);
    assign LT = (A < B);
    assign EQ = (A == B);
endmodule
