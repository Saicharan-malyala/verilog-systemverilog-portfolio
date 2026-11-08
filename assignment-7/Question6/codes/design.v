`timescale 1ns/1ps
module piso4 (
    input  clk, rst, load,
    input  [3:0] pin,
    output sout
);
    reg [3:0] sr;
    always @(posedge clk or posedge rst) begin
        if (rst)
            sr <= 4'b0000;
        else if (load)
            sr <= pin;
        else
            sr <= {sr[2:0], 1'b0};
    end
    assign sout = sr[3];
endmodule
