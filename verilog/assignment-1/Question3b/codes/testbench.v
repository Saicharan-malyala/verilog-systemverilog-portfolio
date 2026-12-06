`timescale 1ns/1ps
module mux64_using_mux8_tb;
    reg [63:0] D;
    reg [5:0] S;
    wire Y;
    integer i;
    mux64_using_mux8 dut ( .D(D), .S(S), .Y(Y) );
    initial begin
        D = 64'hA5A5_F0F0_1234_5678;
        for (i = 0; i < 64; i = i + 1) begin
            S = i;
            #10;
            if (Y !== D[i])
                $display("ERROR: S=%d, Y=%b, Expected=%b", i, Y, D[i]);
            else
                $display("PASS: S=%d, Y=%b", i, Y);
        end
        $finish;
    end
endmodule
