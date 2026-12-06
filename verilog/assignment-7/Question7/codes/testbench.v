`timescale 1ns/1ps
module pipo4_tb;
reg clk, rst;
reg [3:0] d;
wire [3:0] q;
pipo4 uut (.clk(clk), .rst(rst), .d(d), .q(q));
initial clk = 0;
always #5 clk = ~clk;
initial begin
    $monitor("time=%0d rst=%b d=%b q=%b", $time, rst, d, q);
    rst = 1; d = 4'b0000; #12;
    rst = 0;
    d = 4'b1010; #10;
    d = 4'b0101; #10;
    d = 4'b1111; #10;
    d = 4'b0011; #1;
    d = 4'b0110; #9;
    d = 4'b1001; #10;
    $finish;
end
endmodule
