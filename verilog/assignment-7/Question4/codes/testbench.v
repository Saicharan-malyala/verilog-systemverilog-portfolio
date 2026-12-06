`timescale 1ns/1ps
module siso4_tb;
reg clk, rst, sin;
wire sout;
siso4 uut (.clk(clk), .rst(rst), .sin(sin), .sout(sout));
initial clk = 0;
always #5 clk = ~clk;
initial begin
    $monitor("time=%0d rst=%b sin=%b sout=%b", $time, rst, sin, sout);
    rst = 1; sin = 0; #12;
    rst = 0;
    sin = 1; #10;
    sin = 0; #10;
    sin = 1; #10;
    sin = 1; #10;
    sin = 0; #60;
    $finish;
end
endmodule
