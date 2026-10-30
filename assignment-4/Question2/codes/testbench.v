`timescale 1ns / 1ps
module bcd_to_7seg_tb;
    reg [3:0] bcd;
    wire [6:0] seg;
    bcd_to_7seg uut (.bcd(bcd),.seg(seg));
    initial begin
        $monitor ("seg=%b bcd=%b", seg,bcd);
        bcd = 4'd0; #10;
        bcd = 4'd1; #10;
        bcd = 4'd2; #10;
        bcd = 4'd3; #10;
        bcd = 4'd4; #10;
        bcd = 4'd5; #10;
        bcd = 4'd6; #10;
        bcd = 4'd7; #10;
        bcd = 4'd8; #10;
        bcd = 4'd9; #10;
        bcd = 4'd12; #10;
        $finish;
    end
endmodule
