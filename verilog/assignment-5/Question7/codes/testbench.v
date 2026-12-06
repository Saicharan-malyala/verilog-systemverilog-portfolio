`timescale 1ns/1ps
module jk_ff_tb;
reg clk, j, k;
wire q;
jk_ff uut (.clk(clk), .j(j), .k(k), .q(q));
initial clk = 0;
always #5 clk = ~clk;

initial begin
    $monitor("time=%0d clk=%b j=%b k=%b q=%b", $time, clk, j, k, q);
    j = 0; k = 0; #10;
    j = 1; k = 0; #10;
    j = 0; k = 0; #10;
    j = 0; k = 1; #10;
    j = 1; k = 1; #10;
    j = 1; k = 1; #10;
    j = 1; k = 1; #10;
    j = 0; k = 1; #10;
    $finish;
end
endmodule
