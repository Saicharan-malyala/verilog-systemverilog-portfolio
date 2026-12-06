`timescale 1ns/1ps
module swap (
    input  clk,
    output reg a, b
);
    initial begin
        a = 1'b0;
        b = 1'b1;
    end
    always @(posedge clk) begin
        a = b;
        b = a;
    end
endmodule

module swap_nb (
    input  clk,
    output reg a, b
);
    initial begin
        a = 1'b0;
        b = 1'b1;
    end

    always @(posedge clk) begin
        a <= b;
        b <= a;
    end
endmodule
