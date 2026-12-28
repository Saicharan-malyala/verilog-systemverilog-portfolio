// -----------------------------------------------------------------------------
// sync_fifo.sv
// 8-deep, 8-wide Synchronous FIFO with registered read output.
// Uses an extra MSB on write_ptr and read_ptr (4 bits for depth 8) to
// distinguish full from empty cleanly.
//
// Manual fault-injection lines (keep commented out for clean runs)
// -----------------------------------------------------------------------------
`timescale 1ns/1ps

module sync_fifo (
    input  logic       clk,
    input  logic       reset,      // active-high synchronous reset
    input  logic       write_en,   // write request
    input  logic       read_en,    // read request
    input  logic [7:0] write_data, // write data input
    output logic [7:0] read_data,  // registered read data output
    output logic       full,       // high when all 8 entries are occupied
    output logic       empty,      // high when 0 entries are occupied
    output logic [3:0] write_ptr,  // exposed for learning/waveform debug
    output logic [3:0] read_ptr    // exposed for learning/waveform debug
);

    localparam int DEPTH = 8;

    logic [7:0] memory [0:DEPTH-1];

    // Accepted operations (gated by current flags)
    logic write_accepted;
    logic read_accepted;

    assign empty = (write_ptr == read_ptr);
    // Full when wrap MSBs differ and lower 3 index bits match
    assign full  = (write_ptr[3] != read_ptr[3]) && (write_ptr[2:0] == read_ptr[2:0]);
    // [FAULT 2 - Broken full MSB check]:
    assign full = (write_ptr[2:0] == read_ptr[2:0]);

    //assign write_accepted = write_en && !full;
    // [FAULT 1 - Missing !full guard]:
    //assign write_accepted = write_en;
    assign read_accepted  = read_en && !empty;

    always_ff @(posedge clk) begin
        if (reset) begin
            write_ptr <= 4'd0;
            read_ptr  <= 4'd0;
            read_data <= 8'd0;
        end else begin
            if (write_accepted) begin
                memory[write_ptr[2:0]] <= write_data;
                write_ptr              <= write_ptr + 4'd1;
                // [FAULT 3 - Missing pointer wrap bit]:
                 //write_ptr <= {1'b0, write_ptr[2:0] + 3'd1};
            end

            if (read_accepted) begin
                read_data <= memory[read_ptr[2:0]];
                read_ptr  <= read_ptr + 4'd1;
            end
        end
    end

endmodule
