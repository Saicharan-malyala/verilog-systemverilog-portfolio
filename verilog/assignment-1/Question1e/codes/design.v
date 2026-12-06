module full_adder (
    input  wire A, B, Cin,
    output wire Sum, Cout
);
    assign Sum  = A ^ B ^ Cin;
    assign Cout = (A & B) | (A & Cin) | (B & Cin);
endmodule

module full_subtractor (
    input  wire A, B, Bin,
    output wire Difference, Bout
);
    assign Difference = A ^ B ^ Bin;
    assign Bout = ((~A) & B) |
                 ((~A) & Bin) |
                 (B & Bin);
endmodule
