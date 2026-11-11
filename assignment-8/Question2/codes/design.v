module mod6(
input clk,rst,
output reg [2:0]count
    );
always@(posedge clk)begin
if(rst)
count<=3'b000;
else if(count == 3'b101)
count <= 3'b000;
else
count<=count+1'b1;
end
endmodule
