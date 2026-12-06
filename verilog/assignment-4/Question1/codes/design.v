`timescale 1ns / 1ps
module addsub4(
    input [3:0] a, b,
    input sub,
    output reg [3:0] result,
    output reg cout
    );
    always @(*) begin
        if (sub == 0)
            {cout, result} = {1'b0, a} + {1'b0, b};
        else
            {cout, result} = {1'b0, a} + {1'b0, ~b} + 1'b1;
    end
endmodule
