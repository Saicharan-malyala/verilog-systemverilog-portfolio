`timescale 1ns/1ps
module mux2 (
    input  wire A,
    input  wire B,
    input  wire S,
    output wire Y
);
    assign Y = S ? B : A;
endmodule

module mux8_using_mux2 (
    input  wire [7:0] D,
    input  wire [2:0] S,
    output wire Y
);
    wire [3:0] L1;
    wire [1:0] L2;
    mux2 m0 (.A(D[0]), .B(D[1]), .S(S[0]), .Y(L1[0]));
    mux2 m1 (.A(D[2]), .B(D[3]), .S(S[0]), .Y(L1[1]));
    mux2 m2 (.A(D[4]), .B(D[5]), .S(S[0]), .Y(L1[2]));
    mux2 m3 (.A(D[6]), .B(D[7]), .S(S[0]), .Y(L1[3]));
    mux2 m4 (.A(L1[0]), .B(L1[1]), .S(S[1]), .Y(L2[0]));
    mux2 m5 (.A(L1[2]), .B(L1[3]), .S(S[1]), .Y(L2[1]));
    mux2 m6 (.A(L2[0]), .B(L2[1]), .S(S[2]), .Y(Y));
endmodule
