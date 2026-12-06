`timescale 1ns/1ps
module mux8_unit (
    input  wire [7:0] D,
    input  wire [2:0] S,
    output wire Y
);
    assign Y = D[S];
endmodule

module mux64_using_mux8 (
    input  wire [63:0] D,
    input  wire [5:0] S,
    output wire Y
);
    wire [7:0] L1;
    mux8_unit m0 (.D(D[7:0]),   .S(S[2:0]), .Y(L1[0]));
    mux8_unit m1 (.D(D[15:8]),  .S(S[2:0]), .Y(L1[1]));
    mux8_unit m2 (.D(D[23:16]), .S(S[2:0]), .Y(L1[2]));
    mux8_unit m3 (.D(D[31:24]), .S(S[2:0]), .Y(L1[3]));
    mux8_unit m4 (.D(D[39:32]), .S(S[2:0]), .Y(L1[4]));
    mux8_unit m5 (.D(D[47:40]), .S(S[2:0]), .Y(L1[5]));
    mux8_unit m6 (.D(D[55:48]), .S(S[2:0]), .Y(L1[6]));
    mux8_unit m7 (.D(D[63:56]), .S(S[2:0]), .Y(L1[7]));
    mux8_unit m8 (.D(L1),       .S(S[5:3]), .Y(Y));
endmodule
