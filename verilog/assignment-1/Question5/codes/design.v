`timescale 1ns/1ps
module equality_compare (
    input  wire [3:0] A,
    input  wire [3:0] B,
    output wire EQ_Logical,
    output wire EQ_Case
);
    assign EQ_Logical = (A == B);
    assign EQ_Case    = (A === B);
endmodule
