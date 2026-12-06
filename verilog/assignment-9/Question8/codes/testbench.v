`timescale 1ns/1ps
module seq1331_mealy_tb;
reg clk, rst;
reg [1:0] din;
wire detect;
integer i;
reg [61:0] pattern = {2'd1,2'd3,2'd3,2'd1,2'd1,2'd3,2'd3,2'd1,2'd0,2'd1,2'd3,2'd3,2'd1,
2'd3,2'd3,2'd1,2'd2,2'd1,2'd3,2'd1,2'd3,2'd3,2'd3,2'd1,2'd1,2'd1,2'd3,2'd3,2'd1,2'd3,2'd1};
seq1331_mealy uut (.clk(clk), .rst(rst), .din(din), .detect(detect));
initial clk = 0;
always #5 clk = ~clk;
initial begin
    rst = 1; din = 0; #12;
    rst = 0;
    for (i = 0; i < 31; i = i + 1) begin
        din = pattern[61-2*i -: 2];
        #10;
    end
    $finish;
end
endmodule
