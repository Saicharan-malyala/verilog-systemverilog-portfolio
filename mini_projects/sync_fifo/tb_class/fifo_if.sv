// -----------------------------------------------------------------------------
// fifo_if.sv
// -----------------------------------------------------------------------------
`timescale 1ns/1ps

interface fifo_if (input logic clk);
    logic       reset;
    logic       write_en;
    logic       read_en;
    logic [7:0] write_data;
    logic [7:0] read_data;
    logic       full;
    logic       empty;
    logic [3:0] write_ptr;
    logic [3:0] read_ptr;
endinterface
