module comparator4bit (
    input  [3:0] a, b,
    output reg eq, gt, lt
);
    always @(*) begin
        eq = 1'b0; gt = 1'b0; lt = 1'b0;
        if (a == b)
            eq = 1'b1;
        else if (a > b)
            gt = 1'b1;
        else
            lt = 1'b1;
    end
endmodule
