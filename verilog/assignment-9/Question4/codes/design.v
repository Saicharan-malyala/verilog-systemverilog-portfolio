`timescale 1ns/1ps
module sft16 (
    input  clk, rst, serial_in,
    output serial_out
);
    reg [15:0] sr;
    always @(posedge clk or posedge rst) begin
        if (rst)
            sr <= 16'h0000;
        else
            sr <= {sr[14:0], serial_in};
    end
    assign serial_out = sr[15];
endmodule
