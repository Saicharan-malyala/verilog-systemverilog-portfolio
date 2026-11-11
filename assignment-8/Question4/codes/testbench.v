module moore1_tb;
reg clk,rst,x;
wire y;
moore1 dut(.clk(clk),.rst(rst),.x(x),.y(y));
initial clk=0;
always #5 clk=~clk;
initial begin
  rst = 1; x = 0; #12;      // reset
    rst = 0;
x = 1; #10;
    x = 0; #10;
    x = 1; #10;
    x = 0; #10;
    x = 1; #10;
    x = 1; #10;
    x = 0; #10;
    x = 1; #10;
    x = 0; #10;
    x = 0; #10;
    x = 1; #10;
$finish;
end
endmodule
