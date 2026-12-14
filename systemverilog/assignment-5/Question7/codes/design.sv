`timescale 1ns/1ns
module p7_mailbox;

    localparam int N          = 10;
    localparam int THRESHOLD  = 15;
    localparam int BASE_GREEN = 8;
    localparam int LONG_GREEN = 14;

    mailbox #(int) sensor_mb = new();

    task automatic sensor();
        int count;
        for (int i = 1; i <= N; i++) begin
            count = $urandom_range(0, 30);
            sensor_mb.put(count);
            $display("T=%0d\tSENSOR     : sent vehicle count = %0d", $time, count);
            #6;
        end
    endtask

    task automatic controller();
        int count, green;
        for (int i = 1; i <= N; i++) begin
            if (sensor_mb.num() == 0)
                $display("T=%0d\tCONTROLLER : mailbox empty, waiting...", $time);
            sensor_mb.get(count);
            green = (count > THRESHOLD) ? LONG_GREEN : BASE_GREEN;
            $display("T=%0d\tCONTROLLER : txn %0d  count = %0d  pending = %0d  -> green = %0d  (%0s)",
                $time, i, count, sensor_mb.num(), green,
                (count > THRESHOLD) ? "HEAVY" : "normal");
            #(green);
        end
    endtask

    initial begin
        fork
            sensor();
            controller();
        join
        $display("T=%0d\tDone: %0d transactions processed", $time, N);
        $finish;
    end

endmodule
