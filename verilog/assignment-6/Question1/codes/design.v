module d_asynch(
input d,clk,reset,
output reg q
);
always@(posedge clk or negedge reset)
if(reset)
q<=1'b0;
else
q<=d;
endmodule
