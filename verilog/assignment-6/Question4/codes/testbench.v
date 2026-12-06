module tb_sr;
reg s,r;
wire q;
srlatch dut(.s(s),.r(r),.q(q));
initial begin
s=0;r=0;#5;
s=0;r=1;#5;
s=1;r=0;#5;
s=1;r=1;#5;
$finish;
end
endmodule
