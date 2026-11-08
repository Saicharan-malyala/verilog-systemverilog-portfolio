`timescale 1ns/1ps
module down_counter4_tb;
reg clk, rst;
wire [3:0] count;
down_counter4 uut (.clk(clk), .rst(rst), .count(count));
initial clk = 0;
always #5 clk = ~clk;
initial begin
    $monitor("time=%0d rst=%b count=%d (%b)", $time, rst, count, count);
    rst = 1; #12;
    rst = 0; #170;
    $finish;
end
endmodule
