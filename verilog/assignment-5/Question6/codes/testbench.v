`timescale 1ns/1ps
module sr_ff_tb;
reg clk, s, r;
wire q;
sr_ff uut (.clk(clk), .s(s), .r(r), .q(q));
initial clk = 0;
always #5 clk = ~clk;

initial begin
    $monitor("time=%0d clk=%b s=%b r=%b q=%b", $time, clk, s, r, q);
    s = 0; r = 0; #10;
    s = 1; r = 0; #10;
    s = 0; r = 0; #10;
    s = 0; r = 1; #10;
    s = 0; r = 0; #10;
    s = 1; r = 0; #10;
    s = 0; r = 1; #10;
    s = 1; r = 1; #10;
    s = 0; r = 1; #10;
    $finish;
end
endmodule
