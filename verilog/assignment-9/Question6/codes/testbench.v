`timescale 1ns/1ps
module sft8_tb;
    reg clk, rst, load, serial_in;
    reg [7:0] d;
    wire [7:0] q;
    wire serial_out;
    sft8 uut (.clk(clk), .rst(rst), .load(load), .d(d), .serial_in(serial_in), .q(q), .serial_out(serial_out));
    initial clk = 0;
    always #5 clk = ~clk;
    initial begin
        rst = 1; load = 0; d = 8'h00; serial_in = 0; #12;
        rst = 0;
        load = 1; d = 8'b10100101; #10;
        load = 0; serial_in = 1; #40;
        serial_in = 0; #40;
        load = 1; d = 8'b00111100; #10;
        load = 0; serial_in = 0; #30;
        $finish;
    end
endmodule
