module logic_gates (
    input  wire A, B,
    output wire AND_Y,
    output wire OR_Y,
    output wire NOT_A,
    output wire NAND_Y,
    output wire NOR_Y,
    output wire XOR_Y,
    output wire XNOR_Y
);
    assign AND_Y  = A & B;
    assign OR_Y   = A | B;
    assign NOT_A  = ~A;
    assign NAND_Y = ~(A & B);
    assign NOR_Y  = ~(A | B);
    assign XOR_Y  = A ^ B;
    assign XNOR_Y = ~(A ^ B);
endmodule
