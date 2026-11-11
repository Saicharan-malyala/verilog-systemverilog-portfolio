module tb_mod6;
reg clk,rst;
wire [2:0]count;
mod6 dut (.clk(clk),.rst(rst),.count(count));
initial clk=0;
always #5 clk=~clk;
initial begin
rst=1;#10;
rst=0;#180;
$finish;
end
endmodule
