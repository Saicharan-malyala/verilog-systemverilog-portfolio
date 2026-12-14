`timescale 1ns/1ns
module p3_event_sync;

    localparam int CYCLES = 3;
    localparam int RED_T = 10, GREEN_T = 8, YELLOW_T = 3;

    event red_done, green_done, yellow_done;

    task red_proc();
        for (int c = 1; c <= CYCLES; c++) begin
            if (c > 1) @(yellow_done);
            $display("T=%0d\t[cycle %0d] RED    ON", $time, c);
            #RED_T $display("T=%0d\t[cycle %0d] RED    OFF", $time, c);
            -> red_done;
        end
    endtask

    task green_proc();
        for (int c = 1; c <= CYCLES; c++) begin
            @(red_done);
            $display("T=%0d\t[cycle %0d] GREEN  ON", $time, c);
            #GREEN_T $display("T=%0d\t[cycle %0d] GREEN  OFF", $time, c);
            -> green_done;
        end
    endtask

    task yellow_proc();
        for (int c = 1; c <= CYCLES; c++) begin
            @(green_done);
            $display("T=%0d\t[cycle %0d] YELLOW ON", $time, c);
            #YELLOW_T $display("T=%0d\t[cycle %0d] YELLOW OFF", $time, c);
            -> yellow_done;
        end
    endtask

    initial begin
        fork
            red_proc();
            green_proc();
            yellow_proc();
        join
        $display("T=%0d\tSimulation complete (%0d cycles)", $time, CYCLES);
        $finish;
    end

endmodule
