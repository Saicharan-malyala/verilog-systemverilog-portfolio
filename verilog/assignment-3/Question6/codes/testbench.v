`timescale 1ns/1ps
module comparator1bit_df_tb;
reg a, b;
wire eq, gt, lt;

comparator1bit_df uut (.a(a), .b(b), .eq(eq), .gt(gt), .lt(lt));

initial begin
    $monitor("time=%0t a=%b b=%b eq=%b gt=%b lt=%b", $time, a, b, eq, gt, lt);

    a = 0; b = 0; #10;
    a = 0; b = 1; #10;
    a = 1; b = 0; #10;
    a = 1; b = 1; #10;

    $finish;
end
endmodule
