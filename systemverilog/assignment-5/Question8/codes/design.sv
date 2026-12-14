`timescale 1ns/1ns
module p8_traffic_controller;

    localparam int CYCLES = 3;
    localparam int RED_T = 10, GREEN_T = 8, YELLOW_T = 3;

    event red_ev, green_ev, yellow_ev;
    int pass_cnt = 0;

    task automatic red_proc();
        #1;
        for (int c = 1; c <= CYCLES; c++) begin
            if (c > 1) @(yellow_ev);
            $display("T=%0d\t[Cycle %0d] RED ON (Duration: %0d)", $time, c, RED_T);
            #RED_T -> red_ev;
        end
    endtask

    task automatic green_proc();
        for (int c = 1; c <= CYCLES; c++) begin
            @(red_ev);
            $display("T=%0d\t[Cycle %0d] GREEN ON (Duration: %0d)", $time, c, GREEN_T);
            #GREEN_T -> green_ev;
        end
    endtask

    task automatic yellow_proc();
        for (int c = 1; c <= CYCLES; c++) begin
            @(green_ev);
            $display("T=%0d\t[Cycle %0d] YELLOW ON (Duration: %0d)", $time, c, YELLOW_T);
            #YELLOW_T -> yellow_ev;
        end
    endtask

    task automatic monitor_proc();
        for (int c = 1; c < CYCLES; c++) begin
            wait_order(red_ev, green_ev, yellow_ev, red_ev) begin
                pass_cnt++;
                $display("T=%0d\tSequence Red -> Green -> Yellow -> Red PASS", $time);
            end
            else
                $error("T=%0d\tSequence FAIL", $time);
        end
    endtask

    initial begin
        fork
            red_proc();
            green_proc();
            yellow_proc();
            monitor_proc();
        join
        $display("T=%0d\tSEQUENCE VERIFIED over %0d cycles", $time, CYCLES);
        $finish;
    end

endmodule
