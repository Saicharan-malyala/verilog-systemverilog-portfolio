`timescale 1ns/1ps
module ring_counter4_tb;
reg clk, rst;
wire [3:0] q;
ring_counter4 uut (.clk(clk), .rst(rst), .q(q));
initial clk = 0;
always #5 clk = ~clk;
initial begin
    $monitor("time=%0d rst=%b q=%b", $time, rst, q);
    rst = 1; #12;
    rst = 0; #90;
    $finish;
end
endmodule
