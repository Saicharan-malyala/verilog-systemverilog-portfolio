`timescale 1ns / 1ps
module addsub4_tb;
    reg [3:0]a ,b;
    reg sub;
    wire [3:0] result;
    wire cout;
    addsub4 uut (.a(a),.b(b),.sub(sub),.result(result),.cout(cout));
    initial begin
        $monitor("sub=%b a=%b b=%b result=%b cout=%b", sub, a, b, result, cout);
        sub = 0; a=4'd2; b=4'd5; #10;
        sub = 0; a=4'd15; b=4'd1; #10;
        sub = 1; a=4'd2; b=4'd5; #10;
        sub = 1; a=4'd3; b=4'd9; #10;
        $finish;
    end
endmodule
