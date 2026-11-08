`timescale 1ns/1ps
module down_counter4 (
    input  clk, rst,
    output reg [3:0] count
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            count <= 4'b0000;
        else
            count <= count - 4'd1;
    end
endmodule
