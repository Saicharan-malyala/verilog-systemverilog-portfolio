`timescale 1ns/1ps
module piso4_tb;
reg clk, rst, load;
reg [3:0] pin;
wire sout;
piso4 uut (.clk(clk), .rst(rst), .load(load), .pin(pin), .sout(sout));
initial clk = 0;
always #5 clk = ~clk;
initial begin
    $monitor("time=%0d rst=%b load=%b pin=%b sout=%b", $time, rst, load, pin, sout);
    rst = 1; load = 0; pin = 4'b0000; #12;
    rst = 0;
    load = 1; pin = 4'b1011; #10;
    load = 0; #50;
    load = 1; pin = 4'b0101; #10;
    load = 0; #50;
    $finish;
end
endmodule
