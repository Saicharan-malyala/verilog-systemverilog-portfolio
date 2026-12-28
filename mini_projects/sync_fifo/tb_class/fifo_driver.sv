// -----------------------------------------------------------------------------
// fifo_driver.sv
// -----------------------------------------------------------------------------

class fifo_driver;
    virtual fifo_if             vif;
    mailbox #(fifo_transaction) gen_to_driver;
    int                         driven_count = 0;

    function new(virtual fifo_if vif, mailbox #(fifo_transaction) gen_to_driver);
        this.vif           = vif;
        this.gen_to_driver = gen_to_driver;
    endfunction

    task run();
        fifo_transaction txn;
        forever begin
            gen_to_driver.get(txn);
            @(negedge vif.clk);
            vif.reset      = txn.reset;
            vif.write_en   = txn.write_en;
            vif.read_en    = txn.read_en;
            vif.write_data = txn.write_data;
            driven_count++;
        end
    endtask
endclass
