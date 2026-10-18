`timescale 1ns/1ps
module comparator4_tb;
    reg [3:0] A;
    reg [3:0] B;
    wire GT;
    wire LT;
    wire EQ;
    comparator4 dut ( .A(A), .B(B), .GT(GT), .LT(LT), .EQ(EQ) );
    initial begin
        $monitor("Time=%0t | A=%d B=%d | GT=%b LT=%b EQ=%b", $time, A, B, GT, LT, EQ);
        A = 4'd5;  B = 4'd3;  #10;
        A = 4'd2;  B = 4'd9;  #10;
        A = 4'd7;  B = 4'd7;  #10;
        A = 4'd15; B = 4'd0;  #10;
        A = 4'd0;  B = 4'd15; #10;
        A = 4'd0;  B = 4'd0;  #10;
        $finish;
    end
endmodule
