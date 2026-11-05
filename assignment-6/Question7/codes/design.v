`timescale 1ns/1ps
module jk_latch (
    input  en, j, k,
    output reg q
);
    always @(en or j or k) begin
        if (en) begin
            case ({j, k})
                2'b00: q = q;
                2'b01: q = 1'b0;
                2'b10: q = 1'b1;
                2'b11: q = ~q;
            endcase
        end
    end
endmodule
