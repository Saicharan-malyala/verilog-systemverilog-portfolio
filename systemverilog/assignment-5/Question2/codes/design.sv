`timescale 1ns/1ns
module p2_join_any_none;

    task red_signal();
        $display("T=%0d\t RED    ON", $time);
        #10 $display("T=%0d\t RED    OFF", $time);
    endtask

    task yellow_signal();
        $display("T=%0d\t YELLOW ON", $time);
        #3 $display("T=%0d\t YELLOW OFF", $time);
    endtask

    task green_signal();
        $display("T=%0d\t GREEN  ON", $time);
        #8 $display("T=%0d\t GREEN  OFF", $time);
    endtask

    initial begin
        $display("==== fork...join ====");
        fork
            red_signal();
            green_signal();
            yellow_signal();
        join
        $display("T=%0d\t>> after join       : ALL 3 tasks finished", $time);

        $display("\n==== fork...join_any ====");
        fork
            red_signal();
            green_signal();
            yellow_signal();
        join_any
        $display("T=%0d\t>> after join_any   : FIRST task finished (others still running)", $time);
        wait fork;
        $display("T=%0d\t>> after wait fork  : all children finished", $time);

        $display("\n==== fork...join_none ====");
        fork
            red_signal();
            green_signal();
            yellow_signal();
        join_none
        $display("T=%0d\t>> after join_none  : parent continues IMMEDIATELY", $time);
        wait fork;
        $display("T=%0d\t>> after wait fork  : all children finished", $time);

        $finish;
    end

endmodule
