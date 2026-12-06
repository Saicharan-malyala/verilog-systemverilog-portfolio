typedef struct packed {
    logic [7:0] red;
    logic [7:0] green;
    logic [7:0] blue;
} rgb_t;

module color;
    rgb_t pixel = 24'h00FF00;
    logic [23:0] pure_green;
    assign pure_green = pixel;
    initial begin
        $display("Color Vector (hex): 24'h%h", pure_green);
    end
endmodule
