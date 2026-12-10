class calculator;
    int a;
    int b;

    function int add();
        return a + b;
    endfunction

    function int sub();
        return a - b;
    endfunction

    function int mul();
        return a * b;
    endfunction

    function int div();
        if (b == 0) begin
            $display("Error: division by zero");
            return 0;
        end
        return a / b;
    endfunction
endclass

program calculator_test;
    calculator calc;

    initial begin
        calc = new();

        calc.a = 20;
        calc.b = 5;
        $display("A = %0d, B = %0d", calc.a, calc.b);
        $display("Addition       : %0d", calc.add());
        $display("Subtraction    : %0d", calc.sub());
        $display("Multiplication : %0d", calc.mul());
        $display("Division       : %0d", calc.div());

        calc.a = 37;
        calc.b = 8;
        $display("A = %0d, B = %0d", calc.a, calc.b);
        $display("Addition       : %0d", calc.add());
        $display("Subtraction    : %0d", calc.sub());
        $display("Multiplication : %0d", calc.mul());
        $display("Division       : %0d", calc.div());

        calc.a = 10;
        calc.b = 0;
        $display("A = %0d, B = %0d", calc.a, calc.b);
        $display("Division       : %0d", calc.div());
    end
endprogram
