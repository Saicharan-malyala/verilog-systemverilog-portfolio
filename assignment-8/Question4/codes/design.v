module moore1(
input clk,rst,x,
output reg y
);
localparam s0=2'b00,s1=2'b01,s2=2'b10,s3=2'b11;
reg [1:0] st,nxtst;
always @(posedge clk or posedge rst) begin
if(rst)
st<=s0;
else
st<=nxtst;
end
always @(*) begin
case(st)
s0: if(x==1'b1) nxtst=s1;
else nxtst=s0;
s1: if(x==1'b1) nxtst=s1;
else nxtst=s2;
s2: if(x==1'b1) nxtst=s3;
else nxtst=s0;
s3: if(x==1'b1) nxtst=s1;
else nxtst=s2;
default: nxtst=s0;
endcase
end
always @(*) begin
if(st==s3)
y=1'b1;
else
y=1'b0;
end
endmodule
