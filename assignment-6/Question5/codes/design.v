`timescale 1ns/1ps
module gatedsr (
    input  en, s, r,
    output reg q
);
    always @(en or s or r) begin
        if (en) begin
            case ({s, r})
                2'b00: q = q;
                2'b01: q = 1'b0;
                2'b10: q = 1'b1;
            endcase
        end
    end
endmodule
