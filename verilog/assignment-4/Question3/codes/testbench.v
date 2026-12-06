`timescale 1ns / 1ps
module alu4_tb;
    reg [3:0] a, b;
    reg [1:0] sel;
    wire [3:0] y;
    wire  cout;
    alu4 uut (.a(a),.b(b),.sel(sel),.y(y),.cout(cout));
    initial begin
        $monitor("sel=%b a=%b b=%b y=%b cout=%b", sel, a, b, y, cout);
        a = 4'b1100; b = 4'b1010;
        sel=2'b00; #10;
        sel=2'b01; #10;
        sel=2'b10; #10;
        sel=2'b11; #10;
        a = 4'b0011; b = 4'b1001;
            sel = 2'b00; #10;
            sel = 2'b01; #10;
            sel = 2'b10; #10;
            sel = 2'b11; #10;
        $finish;
    end
endmodule
