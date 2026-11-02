`timescale 1ns/1ps
module t_ff_tb;
reg clk, t;
wire q;
t_ff uut (.clk(clk), .t(t), .q(q));
initial clk = 0;
always #5 clk = ~clk;

initial begin
    $monitor("time=%0d clk=%b t=%b q=%b", $time, clk, t, q);
    t = 0; #10;
    t = 1; #10;
    t = 1; #10;
    t = 0; #10;
    t = 1; #10;
    t = 0; #10;
    $finish;
end
endmodule
