module tb_moore4;
reg clk,rst,x;
wire y;
integer i;
reg [12:0] data;
moore4 dut(.clk(clk),.rst(rst),.x(x),.y(y));
always #5 clk=~clk;
initial begin
clk=0;
rst=1;
x=0;
data=13'b1101101101110;
#10;
rst=0;
for(i=12;i>=0;i=i-1) begin
x=data[i];
#10;
end
#20;
$finish;
end
endmodule
