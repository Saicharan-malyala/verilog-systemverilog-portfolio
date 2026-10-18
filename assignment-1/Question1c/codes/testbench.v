`timescale 1ns/1ps
module logic_gates_tb;
    reg A, B;
    wire AND_Y, OR_Y, NOT_A;
    wire NAND_Y, NOR_Y, XOR_Y, XNOR_Y;
    integer i;

    logic_gates dut (
        .A(A), .B(B),
        .AND_Y(AND_Y),
        .OR_Y(OR_Y),
        .NOT_A(NOT_A),
        .NAND_Y(NAND_Y),
        .NOR_Y(NOR_Y),
        .XOR_Y(XOR_Y),
        .XNOR_Y(XNOR_Y)
    );

    initial begin
        $monitor("A=%b B=%b AND=%b OR=%b NOT_A=%b NAND=%b NOR=%b XOR=%b XNOR=%b",
                 A, B, AND_Y, OR_Y, NOT_A,
                 NAND_Y, NOR_Y, XOR_Y, XNOR_Y);

        for (i = 0; i < 4; i = i + 1) begin
            {A, B} = i;
            #10;
        end

        $finish;
    end
endmodule
