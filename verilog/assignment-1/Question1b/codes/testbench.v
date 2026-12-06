`timescale 1ns/1ps
module demux1to4_tb;
    reg D;
    reg [1:0] S;
    wire [3:0] Y;
    integer i, j;
    demux1to4 dut (
        .D(D),
        .S(S),
        .Y(Y)
    );
    initial begin
        $monitor("Time=%0t D=%b S=%b Y=%b", $time, D, S, Y);
        for (i = 0; i < 2; i = i + 1) begin
            D = i;
            for (j = 0; j < 4; j = j + 1) begin
                S = j;
                #10;
            end
        end
        $finish;
    end
endmodule
