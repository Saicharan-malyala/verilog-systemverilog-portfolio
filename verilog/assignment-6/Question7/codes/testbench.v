`timescale 1ns/1ps
module jk_latch_tb;
reg en, j, k;
wire q;

jk_latch uut (.en(en), .j(j), .k(k), .q(q));

initial begin
    $monitor("time=%0d en=%b j=%b k=%b q=%b", $time, en, j, k, q);

    en = 1; j = 0; k = 1; #10;
    en = 1; j = 0; k = 0; #10;
    en = 1; j = 1; k = 0; #10;
    en = 1; j = 0; k = 0; #10;
    en = 1; j = 1; k = 1; #10;
    en = 0; j = 0; k = 1; #10;
    en = 0; j = 1; k = 1; #10;
    en = 1; j = 1; k = 1; #10;
    en = 0; j = 0; k = 0; #10;
    $finish;
end
endmodule
