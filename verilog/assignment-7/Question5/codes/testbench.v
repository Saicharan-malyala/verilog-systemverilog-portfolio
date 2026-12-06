`timescale 1ns/1ps
module sipo4_tb;
reg clk, rst, sin;
wire [3:0] q;
sipo4 uut (.clk(clk), .rst(rst), .sin(sin), .q(q));
initial clk = 0;
always #5 clk = ~clk;
initial begin
    $monitor("time=%0d rst=%b sin=%b q=%b", $time, rst, sin, q);
    rst = 1; sin = 0; #12;
    rst = 0;
    sin = 1; #10;
    sin = 0; #10;
    sin = 1; #10;
    sin = 1; #10;
    sin = 0; #30;
    $finish;
end
endmodule
