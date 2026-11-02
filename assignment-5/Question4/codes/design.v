`timescale 1ns/1ps
module xor_gate (
    input  a, b,
    output y
);
    supply1 vdd;
    supply0 gnd;
    wire a_n, b_n;
    wire pu;
    wire w1, w2;

    pmos pi1 (a_n, vdd, a);
    nmos ni1 (a_n, gnd, a);
    pmos pi2 (b_n, vdd, b);
    nmos ni2 (b_n, gnd, b);

    pmos p1 (pu, vdd, a);
    pmos p2 (pu, vdd, b);
    pmos p3 (y,  pu,  a_n);
    pmos p4 (y,  pu,  b_n);

    nmos n1 (y,  w1,  a);
    nmos n2 (w1, gnd, b);
    nmos n3 (y,  w2,  a_n);
    nmos n4 (w2, gnd, b_n);
endmodule
