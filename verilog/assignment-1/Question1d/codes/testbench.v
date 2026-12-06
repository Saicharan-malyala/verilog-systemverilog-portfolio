`timescale 1ns/1ps
module half_adder_subtractor_tb;
    reg A, B;
    wire Sum, Carry, Difference, Borrow;
    integer i;

    half_adder ha ( .A(A), .B(B), .Sum(Sum), .Carry(Carry) );
    half_subtractor hs ( .A(A), .B(B), .Difference(Difference), .Borrow(Borrow) );

    initial begin
        $monitor("A=%b B=%b | HA: Sum=%b Carry=%b | HS: Difference=%b Borrow=%b",
                 A, B, Sum, Carry, Difference, Borrow);
        for (i = 0; i < 4; i = i + 1) begin
            {A, B} = i;
            #10;
        end
        $finish;
    end
endmodule
