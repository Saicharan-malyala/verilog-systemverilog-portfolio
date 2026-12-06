`timescale 1ns/1ps
module decoder2to4_tb;
reg a1, a0;
wire y0, y1, y2, y3;

decoder2to4 uut (.a1(a1), .a0(a0), .y0(y0), .y1(y1), .y2(y2), .y3(y3));

initial begin
    $monitor("a1=%b a0=%b y3y2y1y0=%b%b%b%b", a1, a0, y3, y2, y1, y0);

    a1 = 0; a0 = 0; #10;
    a1 = 0; a0 = 1; #10;
    a1 = 1; a0 = 0; #10;
    a1 = 1; a0 = 1; #10;

    $finish;
end
endmodule
