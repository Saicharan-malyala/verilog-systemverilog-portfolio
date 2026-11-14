`timescale 1ns/1ps
module seq1331_mealy (
    input clk, rst,
    input [1:0] din,
    output reg detect
);
localparam S0 = 2'b00,
           S1 = 2'b01,
           S2 = 2'b11,
           S3 = 2'b10;
reg [1:0] state, next_state;
always @(posedge clk or posedge rst) begin
    if (rst)
        state <= S0;
    else
        state <= next_state;
end
always @(*) begin
    case (state)
        S0: if (din == 2'd1) next_state = S1;
            else next_state = S0;
        S1: if (din == 2'd3) next_state = S2;
            else if (din == 2'd1) next_state = S1;
            else next_state = S0;
        S2: if (din == 2'd3) next_state = S3;
            else if (din == 2'd1) next_state = S1;
            else next_state = S0;
        S3: if (din == 2'd1) next_state = S0;
            else next_state = S0;
        default: next_state = S0;
    endcase
end
always @(*) begin
    if (state == S3 && din == 2'd1)
        detect = 1'b1;
    else
        detect = 1'b0;
end
endmodule
