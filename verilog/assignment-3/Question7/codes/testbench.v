`timescale 1ns/1ps
module mux4to1_df_tb;
reg i0, i1, i2, i3, s1, s0;
wire y;

mux4to1_df uut (.i0(i0), .i1(i1), .i2(i2), .i3(i3), .s1(s1), .s0(s0), .y(y));

initial begin
    $monitor("time=%0t i3i2i1i0=%b%b%b%b s1s0=%b%b y=%b", $time, i3, i2, i1, i0, s1, s0, y);

    // data pattern 1010
    i3 = 1; i2 = 0; i1 = 1; i0 = 0;
    s1 = 0; s0 = 0; #10;
    s1 = 0; s0 = 1; #10;
    s1 = 1; s0 = 0; #10;
    s1 = 1; s0 = 1; #10;

    // data pattern 0101
    i3 = 0; i2 = 1; i1 = 0; i0 = 1;
    s1 = 0; s0 = 0; #10;
    s1 = 0; s0 = 1; #10;
    s1 = 1; s0 = 0; #10;
    s1 = 1; s0 = 1; #10;

    $finish;
end
endmodule
