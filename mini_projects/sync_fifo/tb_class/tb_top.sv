// -----------------------------------------------------------------------------
// tb_top.sv
// -----------------------------------------------------------------------------
`timescale 1ns/1ps

module tb_top;
    import fifo_pkg::*;

    logic clk;
    initial clk = 1'b0;
    always #5 clk = ~clk;

    fifo_if fifo_bus (.clk(clk));

    initial begin
        fifo_bus.reset      = 1'b1;
        fifo_bus.write_en   = 1'b0;
        fifo_bus.read_en    = 1'b0;
        fifo_bus.write_data = 8'd0;
    end

    sync_fifo dut (
        .clk        (clk),
        .reset      (fifo_bus.reset),
        .write_en   (fifo_bus.write_en),
        .read_en    (fifo_bus.read_en),
        .write_data (fifo_bus.write_data),
        .read_data  (fifo_bus.read_data),
        .full       (fifo_bus.full),
        .empty      (fifo_bus.empty),
        .write_ptr  (fifo_bus.write_ptr),
        .read_ptr   (fifo_bus.read_ptr)
    );

`ifdef ENABLE_SVA_COV
    fifo_sva_cov u_sva_cov (
        .clk       (clk),
        .reset     (fifo_bus.reset),
        .write_en  (fifo_bus.write_en),
        .read_en   (fifo_bus.read_en),
        .full      (fifo_bus.full),
        .empty     (fifo_bus.empty),
        .write_ptr (fifo_bus.write_ptr),
        .read_ptr  (fifo_bus.read_ptr)
    );
`endif

    fifo_test test;

    initial begin
        $dumpfile("fifo_class.vcd");
        $dumpvars(0, tb_top);
        test = new(fifo_bus);
        test.run();
        $finish;
    end

endmodule
