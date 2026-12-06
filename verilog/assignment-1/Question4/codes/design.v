`timescale 1ns/1ps
module shift4 (
    input  wire [3:0] A,
    output wire [3:0] Left_Shift,
    output wire [3:0] Right_Shift
);
    assign Left_Shift  = A << 1;
    assign Right_Shift = A >> 1;
endmodule
