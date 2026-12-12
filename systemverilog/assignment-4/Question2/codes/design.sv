class packet;
    int id;
    int length;
    function new(int i, int l);
        id = i; length = l;
    endfunction
endclass

module tb;
    bit [31:0] mem [bit [31:0]];

    packet q[$];
    packet uq[$];
    bit [31:0] mx[$], mn[$];
    packet pmax[$], pmin[$];

    task add(int i, int l);
        packet p;
        p = new(i, l);
        q.push_back(p);
    endtask

    initial begin
        mem[32'h0000_0010] = 32'd50;
        mem[32'h0010_0000] = 32'd7;
        mem[32'hFFFF_0000] = 32'd900;
        mem[32'h0000_ABCD] = 32'd123;
        $display("Memory entries used = %0d", mem.num());
        mx = mem.max();
        mn = mem.min();
        $display("Memory: largest = %0d, smallest = %0d", mx[0], mn[0]);

        add(1, 40);
        add(2, 10);
        add(3, 25);
        add(2, 10);
        add(4, 70);
        add(3, 25);

        q.sort() with (item.length);
        $display("--- Sorted by length ---");
        foreach (q[i]) $display("id=%0d length=%0d", q[i].id, q[i].length);

        uq = q.unique() with (item.id);
        q = uq;
        $display("--- After unique() on id ---");
        foreach (q[i]) $display("id=%0d length=%0d", q[i].id, q[i].length);

        pmax = q.max() with (item.length);
        pmin = q.min() with (item.length);
        $display("Largest length = %0d (id=%0d)", pmax[0].length, pmax[0].id);
        $display("Smallest length = %0d (id=%0d)", pmin[0].length, pmin[0].id);
    end
endmodule
