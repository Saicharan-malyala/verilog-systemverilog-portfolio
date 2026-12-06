`timescale 1ns/1ps
module mux2to1_gate_tb;
reg i0, i1, sel;
wire y;

mux2to1_gate uut (.i0(i0), .i1(i1), .sel(sel), .y(y));

initial begin
    $monitor("sel=%b i1=%b i0=%b y=%b", sel, i1, i0, y);

    sel = 0; i1 = 0; i0 = 0; #10;
    sel = 0; i1 = 0; i0 = 1; #10;
    sel = 0; i1 = 1; i0 = 0; #10;
    sel = 0; i1 = 1; i0 = 1; #10;
    sel = 1; i1 = 0; i0 = 0; #10;
    sel = 1; i1 = 0; i0 = 1; #10;
    sel = 1; i1 = 1; i0 = 0; #10;
    sel = 1; i1 = 1; i0 = 1; #10;

    $finish;
end
endmodule
