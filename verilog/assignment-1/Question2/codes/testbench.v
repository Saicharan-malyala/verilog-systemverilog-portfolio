`timescale 1ns/1ps
module adder4_tb;
    reg [3:0] A, B;
    reg Cin;
    wire [3:0] Sum;
    wire Cout;
    adder4 dut ( .A(A), .B(B), .Cin(Cin), .Sum(Sum), .Cout(Cout) );
    initial begin
        $monitor("A=%d B=%d Cin=%b | Sum=%d Cout=%b", A, B, Cin, Sum, Cout);
        A = 4'd3; B = 4'd2; Cin = 0; #10;
        A = 4'd7; B = 4'd8; Cin = 0; #10;
        A = 4'd15; B = 4'd1; Cin = 0; #10;
        A = 4'd9; B = 4'd6; Cin = 1; #10;
        A = 4'd15; B = 4'd15; Cin = 1; #10;
        $finish;
    end
endmodule
