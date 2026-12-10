class employee;
    int emp_id;
    int basic_salary;

    function new(int id, int salary);
        emp_id = id;
        basic_salary = salary;
    endfunction

    virtual function int calculate_salary();
        return basic_salary;
    endfunction
endclass

class permanent_employee extends employee;
    int allowances;

    function new(int id, int salary, int allow);
        super.new(id, salary);
        allowances = allow;
    endfunction

    virtual function int calculate_salary();
        return basic_salary + allowances;
    endfunction
endclass

class contract_employee extends employee;
    int fixed_bonus;

    function new(int id, int salary, int bonus);
        super.new(id, salary);
        fixed_bonus = bonus;
    endfunction

    virtual function int calculate_salary();
        return basic_salary + fixed_bonus;
    endfunction
endclass

program employee_test;
    employee emp;
    permanent_employee perm;
    contract_employee cont;

    initial begin
        perm = new(101, 50000, 12000);
        cont = new(201, 30000, 5000);

        emp = perm;
        $display("Employee ID %0d (Permanent) Salary : %0d", emp.emp_id, emp.calculate_salary());

        emp = cont;
        $display("Employee ID %0d (Contract)  Salary : %0d", emp.emp_id, emp.calculate_salary());
    end
endprogram
