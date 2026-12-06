`timescale 1ns/1ps
module updown_counter4_tb;
reg clk, rst, up;
wire [3:0] count;
updown_counter4 uut (.clk(clk), .rst(rst), .up(up), .count(count));
initial clk = 0;
always #5 clk = ~clk;
initial begin
    $monitor("time=%0d rst=%b up=%b count=%d (%b)", $time, rst, up, count, count);
    rst = 1; up = 1; #12;
    rst = 0; #60;
    up = 0; #100;
    $finish;
end
endmodule
