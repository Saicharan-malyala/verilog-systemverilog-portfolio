// -----------------------------------------------------------------------------
// fifo_transaction.sv
// -----------------------------------------------------------------------------

class fifo_transaction;
    // Driven stimulus
    bit       reset;
    bit       write_en;
    bit       read_en;
    bit [7:0] write_data;

    // Sampled pre-edge state (what the DUT saw at posedge clk)
    bit       full_before;
    bit       empty_before;
    bit [3:0] write_ptr_before;
    bit [3:0] read_ptr_before;
    bit [7:0] read_data_before;

    // Sampled post-edge state (after NBA settle)
    bit       full_after;
    bit       empty_after;
    bit [3:0] write_ptr_after;
    bit [3:0] read_ptr_after;
    bit [7:0] read_data_after;

    string    label;

    function new(
        bit       reset      = 1'b0,
        bit       write_en   = 1'b0,
        bit       read_en    = 1'b0,
        bit [7:0] write_data = 8'h00,
        string    label      = "TXN"
    );
        this.reset      = reset;
        this.write_en   = write_en;
        this.read_en    = read_en;
        this.write_data = write_data;
        this.label      = label;
    endfunction
endclass
