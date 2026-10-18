`timescale 1ns/1ps
module tb_mux4to1;
reg i0, i1, i2, i3;
reg s1, s0;
wire y;
mux4to1 dut (
    .i0(i0), .i1(i1), .i2(i2), .i3(i3),
    .s1(s1), .s0(s0),
    .y(y)
);
initial begin
    i0 = 1'b0;
    i1 = 1'b1;
    i2 = 1'b0;
    i3 = 1'b1;
    s1 = 0; s0 = 0; #10;
    $display("S1=%b S0=%b Y=%b", s1, s0, y);
    s1 = 0; s0 = 1; #10;
    $display("S1=%b S0=%b Y=%b", s1, s0, y);
    s1 = 1; s0 = 0; #10;
    $display("S1=%b S0=%b Y=%b", s1, s0, y);
    s1 = 1; s0 = 1; #10;
    $display("S1=%b S0=%b Y=%b", s1, s0, y);
    $finish;
end
endmodule
