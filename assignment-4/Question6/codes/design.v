`timescale 1ns/1ps
module cla4 (
    input  [3:0] a, b,
    input  cin,
    output reg [3:0] sum,
    output reg cout
);
    reg [3:0] g, p;
    reg [4:0] c;

    always @(*) begin
        g = a & b;
        p = a ^ b;

        c[0] = cin;
        c[1] = g[0] | (p[0] & cin);
        c[2] = g[1] | (p[1] & g[0]) | (p[1] & p[0] & cin);
        c[3] = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & cin);
        c[4] = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0])
                    | (p[3] & p[2] & p[1] & p[0] & cin);

        sum  = p ^ c[3:0];
        cout = c[4];
    end
endmodule
