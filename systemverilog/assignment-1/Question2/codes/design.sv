typedef struct {
    logic [31:0] timestamp;
    logic [7:0] sensor_id;
    logic [11:0] temperature_val;
} sensor_data_unpacked_t;

typedef struct packed {
    logic [31:0] timestamp;
    logic [7:0] sensor_id;
    logic [11:0] temperature_val;
} sensor_data_packed_t;

module pack_unpack;
    sensor_data_unpacked_t one;
    sensor_data_packed_t two;

    initial begin
        $display(" Bit length of unpacked : ", $bits(one));
        $display(" Bit length of packed : ", $bits(two));
    end
endmodule
