`timescale 1ns/1ps
module dff_dv_tb;
reg clk_in, rst;
wire clk_out;
dff_dv uut (.clk_in(clk_in),.rst(rst),.clk_out(clk_out));
initial clk_in = 0;
always #5 clk_in = ~clk_in;
initial begin
    rst = 1;
    #10;
    rst = 0;
    #100;
    $finish;
end
endmodule
