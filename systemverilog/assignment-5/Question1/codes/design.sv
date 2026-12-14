`timescale 1ns/1ns
module p1_fork_join;

    task red_signal();
        $display("T=%0d\tRED ON", $time);
        #10 $display("T=%0d\tRED OFF", $time);
    endtask

    task yellow_signal();
        $display("T=%0d\tYELLOW ON", $time);
        #3 $display("T=%0d\tYELLOW OFF", $time);
    endtask

    task green_signal();
        $display("T=%0d\tGREEN ON", $time);
        #8 $display("T=%0d\tGREEN OFF", $time);
    endtask

    initial begin
        $display("---- fork...join : all three signals run concurrently ----");
        fork
            red_signal();
            green_signal();
            yellow_signal();
        join
        $display("T=%0d\tAll signals finished (join released)", $time);
        $finish;
    end

endmodule
