module srlatch(
input s,r,
output reg q
   );
initial q<=1'b0;
always@(*)begin
case({s,r})
2'b00:q<=q;
2'b01:q<=0;
2'b10:q<=1;
2'b11:q<=1'bx;
default:q<=1'b0;
endcase
end
endmodule
