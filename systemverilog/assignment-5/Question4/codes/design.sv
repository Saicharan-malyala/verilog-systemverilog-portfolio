`timescale 1ns/1ns
module p4_event_triggered;

    event signal_change;
    int cnt_at = 0;
    int cnt_wait = 0;

    initial begin
        fork
            begin
                #5 -> signal_change;
                $display("T=%0d\tProcess 1: -> triggered", $time);
            end
            begin
                #5 ->> signal_change;
                $display("T=%0d\tProcess 2: ->> triggered", $time);
            end
            begin
                forever begin
                    @(signal_change);
                    cnt_at++;
                    $display("T=%0d\t@(signal_change) detected (count=%0d)", $time, cnt_at);
                end
            end
            begin
                #5 #0 wait (signal_change.triggered);
                cnt_wait++;
                $display("T=%0d\twait(signal_change.triggered) detected (count=%0d)", $time, cnt_wait);
            end
        join_none

        #10 disable fork;
        $display("Summary -> @(event) detections: %0d | wait(event.triggered) detections: %0d", cnt_at, cnt_wait);
        $finish;
    end

endmodule
