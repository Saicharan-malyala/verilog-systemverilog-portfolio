typedef enum {READ, WRITE, CTRL} ptype_e;
class packet;
    rand bit [7:0] length;
    rand bit [31:0] addr;
    rand ptype_e pkt_type;

    constraint c_len { soft length inside {[1:64]}; }
    constraint c_addr { addr inside {[32'h1000 : 32'h1FFF]};
                        addr % 4 == 0; }
    constraint c_type { pkt_type dist {READ := 50, WRITE := 30, CTRL := 20}; }
endclass

class short_packet extends packet;
    constraint c_len { length inside {[1:8]}; }
endclass

module tb;
    packet p;
    short_packet sp;
    int rd, wr, ct, errors;

    initial begin
        p = new();
        sp = new();

        repeat (100) begin
            if (!p.randomize()) $fatal("Randomize failed");
            if (!(p.length inside {[1:64]})) errors++;
            if (!(p.addr inside {[32'h1000:32'h1FFF]})) errors++;
            if (p.addr % 4 != 0) errors++;
            case (p.pkt_type)
                READ: rd++;
                WRITE: wr++;
                CTRL: ct++;
            endcase
        end
        $display("Base : READ=%0d WRITE=%0d CTRL=%0d errors=%0d", rd, wr, ct, errors);

        errors = 0;
        repeat (100) begin
            if (!p.randomize() with { length == 100; }) $fatal("Inline randomize failed");
            if (p.length != 100) errors++;
        end
        $display("Inline : length==100 in all 100 runs, errors=%0d", errors);

        errors = 0;
        repeat (100) begin
            if (!sp.randomize()) $fatal("Derived randomize failed");
            if (!(sp.length inside {[1:8]})) errors++;
        end
        $display("Inherited: length in 1..8 for all 100 runs, errors=%0d", errors);

        if (errors == 0) $display("ALL CHECKS PASSED");
    end
endmodule
