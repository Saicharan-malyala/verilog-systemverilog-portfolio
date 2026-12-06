module mod12(
input clk,rst,
output reg [3:0]count
    );
always@(posedge clk)begin
if(rst)
count<=4'b0000;
else if(count == 4'b1011)
count <= 4'b0000;
else
count<=count+1'b1;
end
endmodule
