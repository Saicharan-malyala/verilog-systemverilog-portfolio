`timescale 1ns/1ps
module comparator4bit_tb;
reg [3:0] a, b;
wire eq, gt, lt;
integer i, j, errors;

comparator4bit uut (
    .a(a), .b(b), .eq(eq), .gt(gt), .lt(lt)
);
initial begin
    errors = 0;
    $display("Testing all 256 input combinations...");

    for (i = 0; i < 16; i = i + 1) begin
        for (j = 0; j < 16; j = j + 1) begin
            a = i;
            b = j;
            #5;

            if (eq !== (a == b) || gt !== (a > b) || lt !== (a < b)) begin
                errors = errors + 1;
                $display("ERROR: a=%0d b=%0d eq=%b gt=%b lt=%b", a, b, eq, gt, lt);
            end
        end
    end
    if (errors == 0)
        $display("PASS: all 256 combinations are correct");
    else
        $display("FAIL: %0d error(s) found", errors);
    $finish;
end
endmodule
