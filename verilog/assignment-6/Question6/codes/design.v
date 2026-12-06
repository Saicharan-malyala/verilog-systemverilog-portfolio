`timescale 1ns/1ps
module d_latch (
    input  en, d,
    output reg q
);
    always @(en or d) begin
        if (en)
            q = d;
    end
endmodule
