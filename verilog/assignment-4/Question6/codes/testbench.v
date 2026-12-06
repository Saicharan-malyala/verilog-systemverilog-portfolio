`timescale 1ns/1ps
module cla4_tb;
    reg [3:0] a, b;
    reg cin;
    wire [3:0] sum;
    wire cout;

    cla4 uut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    initial begin
        $monitor("a=%d b=%d cin=%b sum=%d cout=%b", a, b, cin, sum, cout);

        a = 4'd0;  b = 4'd0;  cin = 0; #10;
        a = 4'd3;  b = 4'd4;  cin = 0; #10;
        a = 4'd7;  b = 4'd8;  cin = 0; #10;
        a = 4'd15; b = 4'd1;  cin = 0; #10;   // carry out
        a = 4'd15; b = 4'd15; cin = 1; #10;   // max: 31
        a = 4'd9;  b = 4'd6;  cin = 1; #10;
        a = 4'd5;  b = 4'd10; cin = 0; #10;
        a = 4'd12; b = 4'd3;  cin = 1; #10;

        $finish;
    end
endmodule
