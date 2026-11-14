`timescale 1ns/1ps
module sync_ram512 (
    input  clk,
    input  we_n,
    input  re,
    input  [8:0] addr,
    input  [7:0] din,
    output reg [7:0] dout
);
    reg [7:0] mem [0:511];
    always @(posedge clk) begin
        if (we_n == 1'b0)
            mem[addr] <= din;
        if (re == 1'b1)
            dout <= mem[addr];
    end
endmodule
