module gates_beh (
    input  a, b,
    output reg and_out, or_out, not_out,
    output reg nand_out, nor_out, xor_out, xnor_out
);
    always @(*) begin
        and_out  = a & b;
        or_out   = a | b;
        not_out  = ~a;
        nand_out = ~(a & b);
        nor_out  = ~(a | b);
        xor_out  = a ^ b;
        xnor_out = ~(a ^ b);
    end
endmodule
