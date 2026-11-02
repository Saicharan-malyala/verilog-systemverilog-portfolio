`timescale 1ns/1ps
module d_ff_tb;
reg clk, d;
wire q;
d_ff uut (.clk(clk), .d(d), .q(q));
initial clk = 0;
always #5 clk = ~clk;

initial begin
    $monitor("time=%0d clk=%b d=%b q=%b", $time, clk, d, q);
    d = 0; #10;
    d = 1; #10;
    d = 1; #10;
    d = 0; #10;
    d = 1; #10;
    d = 0; #10;
    d = 0; #10;
    $finish;
end
endmodule
