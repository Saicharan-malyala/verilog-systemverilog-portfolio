`timescale 1ns/1ps
module swap_tb;
reg clk;
wire a_blk, b_blk;
swap   u_blk (.clk(clk), .a(a_blk), .b(b_blk));
initial clk = 0;
always #5 clk = ~clk;
initial begin
    $dumpfile("swap_compare.vcd");
    $dumpvars(0, swap_tb);
    #70;
    $finish;
end
endmodule

module swap_nb_tb;
reg clk;
wire a_nb, b_nb;
swap_nb uut  (.clk(clk), .a(a_nb),  .b(b_nb));
initial clk = 0;
always #5 clk = ~clk;
initial begin
    $dumpfile("swap_compare_nb.vcd");
    $dumpvars(0, swap_nb_tb);

    $monitor("time=%0d clk=%b | non-blocking a=%b b=%b",
             $time, clk, a_nb, b_nb);
    #70;
    $finish;
end
endmodule
