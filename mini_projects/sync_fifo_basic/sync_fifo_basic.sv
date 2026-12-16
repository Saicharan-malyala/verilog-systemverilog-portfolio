// -----------------------------------------------------------------------------
// sync_fifo_basic.sv
// 8-deep, 8-wide Counter-Based Synchronous FIFO
// -----------------------------------------------------------------------------
`timescale 1ns/1ps

module sync_fifo_basic #(
    parameter int DATA_WIDTH = 8,
    parameter int DEPTH      = 8,
    parameter int ADDR_WIDTH = $clog2(DEPTH)
) (
    input  logic                  clk,
    input  logic                  rst_n,    // active-low asynchronous reset
    input  logic                  wr_en,
    input  logic                  rd_en,
    input  logic [DATA_WIDTH-1:0] data_in,
    output logic [DATA_WIDTH-1:0] data_out,
    output logic                  full,
    output logic                  empty
);

    logic [DATA_WIDTH-1:0] mem [0:DEPTH-1];
    logic [ADDR_WIDTH-1:0] wr_ptr;
    logic [ADDR_WIDTH-1:0] rd_ptr;
    logic [ADDR_WIDTH:0]   count;

    // Status flags derived directly from count
    assign empty = (count == 0);
    assign full  = (count == DEPTH);

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            wr_ptr   <= '0;
            rd_ptr   <= '0;
            count    <= '0;
            data_out <= '0;
        end else begin
            // Write operation
            if (wr_en && !full) begin
                mem[wr_ptr] <= data_in;
                wr_ptr      <= (wr_ptr == DEPTH - 1) ? '0 : wr_ptr + 1'b1;
            end

            // Read operation
            if (rd_en && !empty) begin
                data_out <= mem[rd_ptr];
                rd_ptr   <= (rd_ptr == DEPTH - 1) ? '0 : rd_ptr + 1'b1;
            end

            // Update FIFO element count
            case ({wr_en && !full, rd_en && !empty})
                2'b00:   count <= count;        // No accepted op
                2'b01:   count <= count - 1'b1; // Read only
                2'b10:   count <= count + 1'b1; // Write only
                2'b11:   count <= count;        // Simultaneous read & write
                default: count <= count;
            endcase
        end
    end

endmodule
