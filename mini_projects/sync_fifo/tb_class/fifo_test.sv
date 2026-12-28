// -----------------------------------------------------------------------------
// fifo_test.sv
// -----------------------------------------------------------------------------

class fifo_test;
    fifo_environment env;
    virtual fifo_if  vif;

    function new(virtual fifo_if vif);
        this.vif = vif;
        env      = new(vif);
    endfunction

    task run();
        $display("[TEST] Starting Sync FIFO active core scenarios (T1-T9)...");
        env.run();
    endtask
endclass
