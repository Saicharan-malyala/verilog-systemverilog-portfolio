class transaction;
    rand bit [7:0] data;
endclass

module tb;
    mailbox #(transaction) gen2drv = new();
    mailbox #(transaction) drv2mon = new();
    semaphore bus_sem = new(1);
    event test_done;

    bit [7:0] bus;
    int N = 5;

    task generator();
        transaction t;
        repeat (N) begin
            t = new();
            void'(t.randomize());
            $display("[GEN] t=%0t data=%0h", $time, t.data);
            gen2drv.put(t);
        end
    endtask

    task driver();
        transaction t;
        repeat (N) begin
            gen2drv.get(t);
            bus_sem.get(1);
            bus = t.data;
            $display("[DRV] t=%0t drove %0h", $time, bus);
            drv2mon.put(t);
            #5;
            bus_sem.put(1);
        end
    endtask

    task monitor();
        transaction t;
        repeat (N) begin
            drv2mon.get(t);
            bus_sem.get(1);
            $display("[MON] t=%0t sampled %0h (expected %0h)", $time, bus, t.data);
            bus_sem.put(1);
        end
        -> test_done;
    endtask

    initial begin
        fork
            generator();
            driver();
            monitor();
        join_none
        @(test_done);
        $display("TEST DONE at %0t", $time);
        $finish;
    end
endmodule
