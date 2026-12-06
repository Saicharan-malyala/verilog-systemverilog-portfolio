`timescale 1ns/1ps
module seq_cdac_moore (
    input clk, rst,
    input [7:0] din,
    output detect
);
localparam [7:0] CH_A = 8'h41,
                 CH_C = 8'h43,
                 CH_D = 8'h44;
localparam [4:0] S0 = 5'b00001,
                 S1 = 5'b00010,
                 S2 = 5'b00100,
                 S3 = 5'b01000,
                 S4 = 5'b10000;
reg [4:0] state, next_state;
always @(posedge clk or posedge rst) begin
    if (rst)
        state <= S0;
    else
        state <= next_state;
end
always @(*) begin
    case (state)
        S0: if (din == CH_C) next_state = S1;
            else next_state = S0;
        S1: if (din == CH_D) next_state = S2;
            else if (din == CH_C) next_state = S1;
            else next_state = S0;
        S2: if (din == CH_A) next_state = S3;
            else if (din == CH_C) next_state = S1;
            else next_state = S0;
        S3: if (din == CH_C) next_state = S4;
            else next_state = S0;
        S4: if (din == CH_D) next_state = S2;
            else if (din == CH_C) next_state = S1;
            else next_state = S0;
        default: next_state = S0;
    endcase
end
assign detect = state[4];
endmodule
