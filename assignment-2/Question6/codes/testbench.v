`timescale 1ns/1ps
module mux4to1_tb;
reg i0, i1, i2, i3;
reg [1:0] sel;
wire y;
mux4to1 uut (
    .i0(i0), .i1(i1), .i2(i2), .i3(i3), .sel(sel), .y(y)
);
initial begin
    $monitor("i3i2i1i0=%b%b%b%b sel=%b y=%b", i3, i2, i1, i0, sel, y);

    // First data pattern: 1010
    i3 = 1; i2 = 0; i1 = 1; i0 = 0;
    sel = 2'b00; #10;
    sel = 2'b01; #10;
    sel = 2'b10; #10;
    sel = 2'b11; #10;

    // Second data pattern: 0101
    i3 = 0; i2 = 1; i1 = 0; i0 = 1;
    sel = 2'b00; #10;
    sel = 2'b01; #10;
    sel = 2'b10; #10;
    sel = 2'b11; #10;

    $finish;
end
endmodule
