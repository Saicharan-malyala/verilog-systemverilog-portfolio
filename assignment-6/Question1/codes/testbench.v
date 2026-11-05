module tb_dasynch;
reg d,clk,reset;
wire q;
d_asynch dut (.d(d),.clk(clk),.reset(reset),.q(q));
initial clk =0;
always #5 clk = ~clk;
initial begin
reset =1;d=0;#5;
reset =0;d=1;#5;
reset =0;d=0;#5;
reset =0;d=1;#5;
$finish;
end

endmodule
