module moore4(
input clk,rst,x,
output reg y
);
localparam s0=3'b000,
s1=3'b001,s2=3'b010,s3=3'b011,s4=3'b100;
reg[2:0]st,nxt_st;
always@(posedge clk)begin
if(rst)
st<=s0;
else
st<= nxt_st;
end
always@(*)begin
case(st)
s0 : nxt_st=x?s1:s0;
s1 : nxt_st=x?s2:s0;
s2 : nxt_st=x?s2:s3;
s3 : nxt_st=x?s4:s0;
s4 : nxt_st=x?s1:s0;
default : nxt_st = s0;
endcase
end
always@(*)begin
y = (st == s4);
end
endmodule
