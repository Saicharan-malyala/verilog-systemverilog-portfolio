`timescale 1ns/1ps
module comparator1bit_df (
    input  a, b,
    output eq, gt, lt
);
    assign eq = ~(a ^ b);   // a == b
    assign gt = a & ~b;     // a >  b
    assign lt = ~a & b;     // a <  b
endmodule
