// -----------------------------------------------------------------------------
// fifo_generator.sv
// Active core generator (easy -> medium complexity, quick to defend):
//  1. Reset baseline
//  2. Alternating write / read
//  3. Fill completely to FULL (8 writes)
//  4. Overflow write while FULL (data intact, write_ptr frozen)
//  5. Drain completely to EMPTY (8 reads)
//  6. Underflow read while EMPTY (read_ptr & read_data frozen)
//  7. Basic pointer wrap-around (crossing index 7 -> 0, MSB 0 -> 1)
//  8. Mid-occupancy simultaneous read & write
//  9. Mid-operation synchronous reset + idle check
// -----------------------------------------------------------------------------

class fifo_generator;
    mailbox #(fifo_transaction) gen_to_driver;
    int total_sent      = 0;
    bit generation_done = 1'b0;

    function new(mailbox #(fifo_transaction) gen_to_driver);
        this.gen_to_driver = gen_to_driver;
    endfunction

    task automatic send_transaction(bit reset, bit write_en, bit read_en, bit [7:0] write_data, string label);
        fifo_transaction txn = new(reset, write_en, read_en, write_data, label);
        gen_to_driver.put(txn);
        total_sent++;
    endtask

    task run();
        // 1. Reset baseline
        send_transaction(1, 0, 0, 8'h00, "T1_INIT_RST");
        send_transaction(1, 0, 0, 8'h00, "T1_INIT_RST");

        // 2. Alternating write and read
        send_transaction(0, 1, 0, 8'h11, "T2_ALT_WR_1");
        send_transaction(0, 0, 1, 8'h00, "T2_ALT_RD_1");
        send_transaction(0, 1, 0, 8'h22, "T2_ALT_WR_2");
        send_transaction(0, 0, 1, 8'h00, "T2_ALT_RD_2");

        // 3. Fill completely to FULL (8 writes)
        for (int i = 0; i < 8; i++)
            send_transaction(0, 1, 0, 8'hA0 + i[7:0], $sformatf("T3_FILL_%0d", i));

        // 4. Overflow write while FULL (must be ignored)
        send_transaction(0, 1, 0, 8'hEE, "T4_OVERFLOW_1");
        send_transaction(0, 1, 0, 8'hFF, "T4_OVERFLOW_2");

        // 5. Drain completely to EMPTY (verify A0..A7 intact)
        for (int i = 0; i < 8; i++)
            send_transaction(0, 0, 1, 8'h00, $sformatf("T5_DRAIN_%0d", i));

        // 6. Underflow read while EMPTY (must be ignored)
        send_transaction(0, 0, 1, 8'h00, "T6_UNDERFLOW_1");
        send_transaction(0, 0, 1, 8'h00, "T6_UNDERFLOW_2");

        // 7. Basic pointer wrap-around (10 pairs crosses 7 -> 8)
        for (int i = 0; i < 10; i++) begin
            send_transaction(0, 1, 0, 8'h30 + i[7:0], $sformatf("T7_WRAP_WR_%0d", i));
            send_transaction(0, 0, 1, 8'h00,          $sformatf("T7_WRAP_RD_%0d", i));
        end

        // 8. Simultaneous R/W at mid-occupancy
        for (int i = 0; i < 4; i++)
            send_transaction(0, 1, 0, 8'h50 + i[7:0], $sformatf("T8_LOAD_%0d", i));
        for (int i = 0; i < 4; i++)
            send_transaction(0, 1, 1, 8'h60 + i[7:0], $sformatf("T8_SIM_MID_%0d", i));
        for (int i = 0; i < 4; i++)
            send_transaction(0, 0, 1, 8'h00, $sformatf("T8_DRAIN_%0d", i));

        // 9. Mid-operation reset + idle hold check
        send_transaction(0, 1, 0, 8'hC1, "T9_PRE_RST");
        send_transaction(0, 0, 0, 8'h00, "T9_IDLE");
        send_transaction(1, 0, 0, 8'h00, "T9_MID_RST");
        send_transaction(0, 1, 0, 8'h77, "T9_POST_WR");
        send_transaction(0, 0, 1, 8'h00, "T9_POST_RD");

        generation_done = 1'b1;
    endtask
endclass
