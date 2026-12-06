`timescale 1ns/1ps
module seq101_moore_non_tb;
reg clk,rst,x;
wire y;
seq101_moore_non uut(.clk(clk),.rst(rst),.x(x),.y(y));
initial clk=0;
always #5 clk=~clk;
initial begin
$monitor("time=%0d rst=%b x=%b y=%b",$time,rst,x,y);
rst=1; x=0; #12;
rst=0;
    // input stream: 1010110100101101010011101
x=1; #10;
x=0; #10;
x=1; #10;
x=0; #10;
x=1; #10;
x=1; #10;
x=0; #10;
x=1; #10;
x=0; #10;
x=0; #10;
x=1; #10;
x=0; #10;
x=1; #10;
x=1; #10;
x=0; #10;
x=1; #10;
x=0; #10;
x=1; #10;
x=0; #10;
x=0; #10;
x=1; #10;
x=1; #10;
x=1; #10;
x=0; #10;
x=1; #10;
x=0; #20;
$finish;
end
endmodule
