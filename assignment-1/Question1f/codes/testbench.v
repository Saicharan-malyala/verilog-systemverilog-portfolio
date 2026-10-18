`timescale 1ns/1ps
module comparator4_tb;
    reg [3:0] A, B;
    wire GT, LT, EQ;
    comparator4 dut ( .A(A), .B(B), .GT(GT), .LT(LT), .EQ(EQ) );
    initial begin
        $monitor("A=%d B=%d | GT=%b LT=%b EQ=%b", A, B, GT, LT, EQ);
        A = 4'd5; B = 4'd3; #10;
        A = 4'd2; B = 4'd9; #10;
        A = 4'd7; B = 4'd7; #10;
        A = 4'd15; B = 4'd0; #10;
        A = 4'd0; B = 4'd15; #10;
        $finish;
    end
endmodule
