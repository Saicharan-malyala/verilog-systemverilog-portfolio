`timescale 1ns/1ps
module shift4_tb;
    reg [3:0] A;
    wire [3:0] Left_Shift;
    wire [3:0] Right_Shift;
    shift4 dut ( .A(A), .Left_Shift(Left_Shift), .Right_Shift(Right_Shift) );
    initial begin
        $monitor("A=%b | Left=%b Right=%b", A, Left_Shift, Right_Shift);
        A = 4'b0001; #10;
        A = 4'b0011; #10;
        A = 4'b1000; #10;
        A = 4'b1011; #10;
        A = 4'b1111; #10;
        $finish;
    end
endmodule
