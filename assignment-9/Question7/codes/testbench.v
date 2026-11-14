`timescale 1ns/1ps
module sync_ram512_tb;
reg clk, we_n, re;
reg [8:0] addr;
reg [7:0] din;
wire [7:0] dout;
sync_ram512 uut (.clk(clk), .we_n(we_n), .re(re), .addr(addr), .din(din), .dout(dout));
initial clk = 0;
always #5 clk = ~clk;
initial begin
    we_n = 1; re = 0; addr = 0; din = 8'h00; #12;
    we_n = 0; addr = 9'd0; din = 8'hAA; #10;
    we_n = 0; addr = 9'd1; din = 8'hBB; #10;
    we_n = 0; addr = 9'd255; din = 8'hCC; #10;
    we_n = 0; addr = 9'd256; din = 8'hDD; #10;
    we_n = 0; addr = 9'd511; din = 8'hEE; #10;
    we_n = 1; #10;
    re = 1; addr = 9'd0; #10;
    re = 1; addr = 9'd1; #10;
    re = 1; addr = 9'd255; #10;
    re = 1; addr = 9'd256; #10;
    re = 1; addr = 9'd511; #10;
    re = 0; addr = 9'd0; #20;
    we_n = 1; re = 0; addr = 9'd0; din = 8'h11; #10;
    re = 1; addr = 9'd0; #10;
    we_n = 0; re = 1; addr = 9'd0; din = 8'h77; #10;
    we_n = 1; re = 1; addr = 9'd0; #10;
    $finish;
end
endmodule
