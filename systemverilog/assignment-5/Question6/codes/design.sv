`timescale 1ns/1ns
module p6_semaphore;

    semaphore crossing_key = new(1);
    bit ns_green, ew_green;
    int violations;

    always @(ns_green or ew_green)
        if (ns_green && ew_green) begin
            violations++;
            $error("T=%0d  BOTH ROADS GREEN!", $time);
        end

    task automatic ns_signal();
        repeat (3) begin
            crossing_key.get(1);
            ns_green = 1;
            $display("T=%0d\tNORTH-SOUTH holds key -> GREEN ON", $time);
            #8 ns_green = 0;
            $display("T=%0d\tNORTH-SOUTH GREEN OFF -> releases key", $time);
            crossing_key.put(1);
            #1;
        end
    endtask

    task automatic ew_signal();
        repeat (3) begin
            crossing_key.get(1);
            ew_green = 1;
            $display("T=%0d\tEAST-WEST   holds key -> GREEN ON", $time);
            #5 ew_green = 0;
            $display("T=%0d\tEAST-WEST   GREEN OFF -> releases key", $time);
            crossing_key.put(1);
            #1;
        end
    endtask

    initial begin
        fork
            ns_signal();
            ew_signal();
        join
        if (violations == 0)
            $display("T=%0d\tVERIFIED: both roads were never green at the same time", $time);
        else
            $display("T=%0d\tFAILED: %0d overlap(s) detected", $time, violations);
        $finish;
    end

endmodule
