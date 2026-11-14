`timescale 1ns/1ps
module sft8 (
    input  clk, rst, load,
    input  [7:0] d,
    input  serial_in,
    output reg [7:0] q,
    output serial_out
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 8'h00;
        else if (load)
            q <= d;
        else
            q <= {serial_in, q[7:1]};
    end
    assign serial_out = q[0];
endmodule
