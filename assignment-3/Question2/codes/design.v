module mux2to1_gate (
    input  i0, i1, sel,
    output y
);
    wire sel_n, w0, w1;

    not g1 (sel_n, sel);
    and g2 (w0, i0, sel_n);
    and g3 (w1, i1, sel);
    or  g4 (y, w0, w1);
endmodule
