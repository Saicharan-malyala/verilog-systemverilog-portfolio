`timescale 1ns/1ns
module p5_wait_order;

    event red_on, green_on, yellow_on;
    int pass_cnt, fail_cnt;

    task automatic checker_proc(input int cycle);
        wait_order (red_on, green_on, yellow_on)
        begin
            pass_cnt++;
            $display("T=%0d\tcycle %0d : Sequence PASS", $time, cycle);
        end
        else
        begin
            fail_cnt++;
            $display("T=%0d\tcycle %0d : Sequence FAIL", $time, cycle);
        end
    endtask

    task automatic driver_proc(input int cycle, input bit correct);
        #1 -> red_on;    $display("T=%0d\tcycle %0d : RED    event", $time, cycle);
        if (correct) begin
            #10 -> green_on;  $display("T=%0d\tcycle %0d : GREEN  event", $time, cycle);
            #8  -> yellow_on; $display("T=%0d\tcycle %0d : YELLOW event", $time, cycle);
        end else begin
            #10 -> yellow_on; $display("T=%0d\tcycle %0d : YELLOW event (wrong)", $time, cycle);
            #8  -> green_on;  $display("T=%0d\tcycle %0d : GREEN  event (wrong)", $time, cycle);
        end
        #3;
    endtask

    task automatic run_cycle(input int cycle, input bit correct);
        fork
            checker_proc(cycle);
            driver_proc(cycle, correct);
        join
    endtask

    initial begin
        $display("==== Correct driver : Red -> Green -> Yellow ====");
        for (int c = 1; c <= 3; c++) run_cycle(c, 1);

        $display("\n==== Wrong driver : Red -> Yellow -> Green ====");
        for (int c = 4; c <= 5; c++) run_cycle(c, 0);

        $display("\nSummary: %0d PASS, %0d FAIL", pass_cnt, fail_cnt);
        $finish;
    end

endmodule
