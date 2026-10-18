`timescale 1ns/1ps
module equality_compare_tb;
    reg [3:0] A, B;
    wire EQ_Logical, EQ_Case;
    equality_compare dut ( .A(A), .B(B), .EQ_Logical(EQ_Logical), .EQ_Case(EQ_Case) );
    initial begin
        $monitor("A=%b B=%b | == %b | === %b", A, B, EQ_Logical, EQ_Case);
        A = 4'b1010; B = 4'b1010; #10;
        A = 4'b1010; B = 4'b1011; #10;
        A = 4'b10x1; B = 4'b10x1; #10;
        A = 4'b10x1; B = 4'b1011; #10;
        A = 4'b10x1; B = 4'b1101; #10;
        $finish;
    end
endmodule
