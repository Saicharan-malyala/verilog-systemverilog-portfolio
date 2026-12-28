// -----------------------------------------------------------------------------
// fifo_monitor.sv
// -----------------------------------------------------------------------------

class fifo_monitor;
    virtual fifo_if             vif;
    mailbox #(fifo_transaction) monitor_to_scoreboard;
    int                         sampled_count = 0;

    function new(virtual fifo_if vif, mailbox #(fifo_transaction) monitor_to_scoreboard);
        this.vif                   = vif;
        this.monitor_to_scoreboard = monitor_to_scoreboard;
    endfunction

    task run();
        forever begin
            fifo_transaction observed = new();
            @(posedge vif.clk);
            observed.reset            = vif.reset;
            observed.write_en         = vif.write_en;
            observed.read_en          = vif.read_en;
            observed.write_data       = vif.write_data;
            observed.full_before      = vif.full;
            observed.empty_before     = vif.empty;
            observed.write_ptr_before = vif.write_ptr;
            observed.read_ptr_before  = vif.read_ptr;
            observed.read_data_before = vif.read_data;

            #1;
            observed.full_after       = vif.full;
            observed.empty_after      = vif.empty;
            observed.write_ptr_after  = vif.write_ptr;
            observed.read_ptr_after   = vif.read_ptr;
            observed.read_data_after  = vif.read_data;

            sampled_count++;
            monitor_to_scoreboard.put(observed);
        end
    endtask
endclass
