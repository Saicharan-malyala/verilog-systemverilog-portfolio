interface adder_if;
    bit [3:0] a, b;
    bit [4:0] sum;
endinterface

module adder_4_bit (
    adder_if add_bus
);
    assign add_bus.sum = add_bus.a + add_bus.b;
endmodule
