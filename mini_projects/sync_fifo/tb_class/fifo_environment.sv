// -----------------------------------------------------------------------------
// fifo_environment.sv
// -----------------------------------------------------------------------------

class fifo_environment;
    fifo_generator  generator;
    fifo_driver     driver;
    fifo_monitor    monitor;
    fifo_scoreboard scoreboard;

    mailbox #(fifo_transaction) gen_to_driver;
    mailbox #(fifo_transaction) monitor_to_scoreboard;
    virtual fifo_if             vif;

    function new(virtual fifo_if vif);
        this.vif              = vif;
        gen_to_driver         = new();
        monitor_to_scoreboard = new();
        generator             = new(gen_to_driver);
        driver                = new(vif, gen_to_driver);
        monitor               = new(vif, monitor_to_scoreboard);
        scoreboard            = new(monitor_to_scoreboard);
    endfunction

    task run();
        fork
            generator.run();
            driver.run();
            monitor.run();
            scoreboard.run();
        join_none

        // Clock-synced completion loop avoids wait() hangs on class properties
        // in Questa Sim GUI and Vivado XSim.
        while (!generator.generation_done || driver.driven_count < generator.total_sent) begin
            @(posedge vif.clk);
        end
        @(posedge vif.clk);
        #2;

        $display("------------------------------------------------------------");
        $display("SYNC FIFO CLASS TB DONE | driven=%0d | checked=%0d | errors=%0d",
                 driver.driven_count, scoreboard.cycle_count, scoreboard.error_count);
        $display("------------------------------------------------------------");
        if (scoreboard.error_count == 0) $display("RESULT: PASS");
        else                             $display("RESULT: FAIL");
    endtask
endclass
