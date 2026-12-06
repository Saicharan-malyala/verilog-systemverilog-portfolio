`timescale 1ns/1ps
module sft16_tb;
reg clk, rst, serial_in;
wire serial_out;
reg [15:0] pattern;
integer i;
sft16 uut (.clk(clk), .rst(rst), .serial_in(serial_in), .serial_out(serial_out));
initial clk = 0;
always #5 clk = ~clk;
initial begin
    pattern = 16'hA5C3;
    rst = 1; serial_in = 0; #12;
    rst = 0;
    for (i = 15; i >= 0; i = i - 1) begin
        serial_in = pattern[i]; #10;
    end
    serial_in = 0; #170;
    $finish;
end
endmodule
