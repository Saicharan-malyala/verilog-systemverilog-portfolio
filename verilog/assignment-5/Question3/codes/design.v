`timescale 1ns/1ps
module or_gate (
    input  a, b,
    output y
);
    supply1 vdd;
    supply0 gnd;
    wire nor_out;
    wire w;

    pmos p1 (w,       vdd, a);
    pmos p2 (nor_out, w,   b);
    nmos n1 (nor_out, gnd, a);
    nmos n2 (nor_out, gnd, b);

    pmos p3 (y, vdd, nor_out);
    nmos n3 (y, gnd, nor_out);
endmodule
