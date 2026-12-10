interface mem_if (input logic clk);
    logic       rst;
    logic       write_en;
    logic       read_en;
    logic [3:0] address;
    logic [7:0] write_data;
    logic [7:0] read_data;
    logic       valid;
endinterface

class memory_operation;
    protected bit [3:0] address;
    protected bit [7:0] data;

    function void set(bit [3:0] a, bit [7:0] d = 0);
        address = a;
        data = d;
    endfunction

    function void display();
        $display("address = %0d, data = 0x%0h", address, data);
    endfunction

    virtual task execute(virtual mem_if vif);
    endtask
endclass

class memory_write extends memory_operation;
    virtual task execute(virtual mem_if vif);
        @(posedge vif.clk);
        vif.write_en   = 1;
        vif.read_en    = 0;
        vif.address    = address;
        vif.write_data = data;
        @(posedge vif.clk);
        vif.write_en   = 0;
        $write("WRITE : ");
        display();
    endtask
endclass

class memory_read extends memory_operation;
    virtual task execute(virtual mem_if vif);
        @(posedge vif.clk);
        vif.read_en  = 1;
        vif.write_en = 0;
        vif.address  = address;
        @(posedge vif.clk);
        vif.read_en  = 0;
        data = vif.read_data;
        $write("READ  : ");
        display();
    endtask
endclass

program mem_test (mem_if vif);
    memory_operation op;
    memory_write     wr;
    memory_read      rd;

    initial begin
        wr = new();
        rd = new();

        vif.write_en = 0;
        vif.read_en  = 0;
        wait (vif.rst == 0);

        wr.set(4'd2, 8'hA5);
        op = wr;
        op.execute(vif);

        wr.set(4'd7, 8'h3C);
        op = wr;
        op.execute(vif);

        rd.set(4'd2);
        op = rd;
        op.execute(vif);

        rd.set(4'd7);
        op = rd;
        op.execute(vif);

        $finish;
    end
endprogram

module tb_top;
    logic clk = 0;
    mem_if intf (clk);

    memory_controller dut (
        .clk        (clk),
        .rst        (intf.rst),
        .write_en   (intf.write_en),
        .read_en    (intf.read_en),
        .address    (intf.address),
        .write_data (intf.write_data),
        .read_data  (intf.read_data),
        .valid      (intf.valid)
    );

    mem_test test (intf);

    always #5 clk = ~clk;

    initial begin
        intf.rst = 1;
        #22 intf.rst = 0;
    end
endmodule
