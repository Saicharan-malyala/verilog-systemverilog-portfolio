module half_adder (
    input wire A, B,
    output wire Sum, Carry
);
    assign Sum = A ^ B;
    assign Carry = A & B;
endmodule

module half_subtractor (
    input wire A, B,
    output wire Difference, Borrow
);
    assign Difference = A ^ B;
    assign Borrow = (~A) & B;
endmodule
