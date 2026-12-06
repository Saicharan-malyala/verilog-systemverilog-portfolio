`timescale 1ns/1ps
module gated_sr_latch_tb;
reg en, s, r;
wire q;

gatedsr uut (.en(en), .s(s), .r(r), .q(q));

initial begin
    $monitor("time=%0d en=%b s=%b r=%b q=%b", $time, en, s, r, q);

    en = 1; s = 0; r = 1; #10;
    en = 1; s = 1; r = 0; #10;
    en = 0; s = 0; r = 1; #10;
    en = 0; s = 1; r = 0; #10;
    en = 1; s = 0; r = 0; #10;
    en = 1; s = 0; r = 1; #10;
    en = 0; s = 1; r = 0; #10;
    en = 1; s = 1; r = 1; #10;
    en = 0; s = 0; r = 1; #10;
    en = 1; s = 1; r = 0; #10;
    $finish;
end
endmodule
