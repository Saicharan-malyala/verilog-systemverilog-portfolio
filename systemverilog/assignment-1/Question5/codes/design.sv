module five;
    byte s_byte;
    logic [7:0] u_byte;
    assign s_byte = 8'hFF;
    assign u_byte = 8'hFF;
    int result_signed;
    logic [15:0] result_unsigned;
    assign result_signed = s_byte;
    assign result_unsigned = u_byte;
    initial begin
        $display(" result_signed: %d, result_unsigned: %d", result_signed, result_unsigned);
        $display("result_signed: %h, result_unsigned: %h", result_signed, result_unsigned);
    end
endmodule
