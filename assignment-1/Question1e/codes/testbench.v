`timescale 1ns/1ps
module full_adder_subtractor_tb;
    reg A, B, Cin, Bin;
    wire Sum, Cout, Difference, Bout;
    integer i;

    full_adder fa (
        .A(A), .B(B), .Cin(Cin),
        .Sum(Sum), .Cout(Cout)
    );

    full_subtractor fs (
        .A(A), .B(B), .Bin(Bin),
        .Difference(Difference), .Bout(Bout)
    );

    initial begin
        $monitor("A=%b B=%b Cin=%b | Sum=%b Cout=%b || Bin=%b Difference=%b Bout=%b",
                 A, B, Cin, Sum, Cout, Bin, Difference, Bout);

        for (i = 0; i < 8; i = i + 1) begin
            A = (i >> 2) & 1;
            B = (i >> 1) & 1;
            Cin = i & 1;
            Bin = i & 1;
            #10;
        end

        $finish;
    end
endmodule
