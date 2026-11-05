module tb_jkasyn;
reg clk, reset, j, k;
wire q;
jk_asyn dut (.clk(clk), .reset(reset), .j(j), .k(k), .q(q));
initial clk=0;
always #5 clk=~clk;
initial begin
reset =0;j=0;k=0;#5;
reset =0;j=0;k=1;#5;
reset =1;j=1;k=0;#5;
reset =1;j=1;k=1;#5;
$finish;
end
endmodule
