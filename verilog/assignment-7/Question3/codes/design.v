`timescale 1ns/1ps
module updown_counter4 (
    input  clk, rst, up,
    output reg [3:0] count
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            count <= 4'b0000;
        else if (up)
            count <= count + 4'd1;
        else
            count <= count - 4'd1;
    end
endmodule
