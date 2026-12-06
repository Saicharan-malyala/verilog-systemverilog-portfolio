`timescale 1ns / 1ps
module incdec4_tb;
    reg [3:0]a;
    reg ctrl;
    wire [3:0]y;

    incdec4 uut (.a(a), .ctrl(ctrl), .y(y));
    initial begin
        ctrl = 0; a=1; #10;
        ctrl =1; a=3; #10;
        $finish;
    end
endmodule
