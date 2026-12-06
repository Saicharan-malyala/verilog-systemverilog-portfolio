`timescale 1ns/1ps
module fulladdr (
    input  a, b, cin,
    output reg sum, cout
);
    always @(*) begin
        sum  = a ^ b ^ cin;
        cout = (a & b) | (b & cin) | (a & cin);
    end
endmodule
