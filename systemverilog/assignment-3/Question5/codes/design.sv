module memory_controller (
    input  logic       clk,
    input  logic       rst,
    input  logic       write_en,
    input  logic       read_en,
    input  logic [3:0] address,
    input  logic [7:0] write_data,
    output logic [7:0] read_data,
    output logic       valid
);
    logic [7:0] memory [0:15];
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            read_data <= 8'b0;
            valid     <= 1'b0;
        end
        else begin
            valid <= 1'b0;
            if (write_en && !read_en) begin
                memory[address] <= write_data;
                valid           <= 1'b1;
            end
            else if (read_en && !write_en) begin
                read_data <= memory[address];
                valid     <= 1'b1;
            end
        end
    end
endmodule
