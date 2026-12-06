`timescale 1ns/1ps
module mux8_using_mux2_tb;
    reg [7:0] D;
    reg [2:0] S;
    wire Y;
    integer i;
    mux8_using_mux2 dut ( .D(D), .S(S), .Y(Y) );
    initial begin
        $monitor("D=%b S=%b | Y=%b", D, S, Y);
        D = 8'b1010_1100;
        for (i = 0; i < 8; i = i + 1) begin
            S = i;
            #10;
        end
        $finish;
    end
endmodule
