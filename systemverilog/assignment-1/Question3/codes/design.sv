typedef union packed {
    logic [31:0] full_word;
    logic [3:0][7:0] bytes;
} word_byte_u;

module un;
    word_byte_u data;
    initial begin
        data.full_word = 32'hDEADBEEF;
        for (int i = 0; i < 4; i++) begin
            $display("bytes[%0d] = 8'h%08h", i, data.bytes[i]);
        end
    end
endmodule
