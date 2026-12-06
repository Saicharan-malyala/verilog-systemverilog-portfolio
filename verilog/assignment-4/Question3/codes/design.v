`timescale 1ns/1ps
module alu4 (
    input  [3:0] a, b,
    input  [1:0] sel,
    output reg [3:0] y,
    output reg cout
);
    always @(*) begin
        cout = 1'b0;
        case (sel)
            2'b00: y = a & b;
            2'b01: y = a | b;
            2'b10: {cout, y} = {1'b0, a} + {1'b0, b};
            2'b11: {cout, y} = {1'b0, a} + {1'b0, ~b} + 1'b1;
            default: y = 4'b0000;
        endcase
    end
endmodule
