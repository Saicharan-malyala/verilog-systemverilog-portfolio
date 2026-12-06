module four;
    logic [3:0] logic_bus;
    bit [3:0] bit_bus;
    initial begin
        $display("Default values -> logic_bus: %b, bit_bus: %b", logic_bus, bit_bus);
        logic_bus = 4'b10X1;
        bit_bus   = logic_bus;
        $display("Updated values -> logic_bus: %b, bit_bus: %b", logic_bus, bit_bus);
    end
endmodule
