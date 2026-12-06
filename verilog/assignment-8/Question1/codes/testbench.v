module tb_mod10;
reg clk,rst;
wire [3:0]count;
mod10 dut (.clk(clk),.rst(rst),.count(count));
initial clk=0;
always #5 clk=~clk;
initial begin
clk=0;rst=1;#10;
rst=0;#180;

$finish;
end
endmodule
