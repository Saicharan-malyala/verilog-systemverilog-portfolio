virtual class atm_operation;
    int account_number;
    int account_balance;

    pure virtual function void withdraw(int amount);
    pure virtual function void check_balance();
endclass

class savings_account extends atm_operation;
    function void withdraw(int amount);
        if (account_balance - amount >= 500) begin
            account_balance -= amount;
            $display("Savings: withdrew %0d", amount);
        end
        else
            $display("Savings: denied, minimum balance 500 required");
    endfunction

    function void check_balance();
        $display("Savings balance = %0d", account_balance);
    endfunction
endclass

class current_account extends atm_operation;
    function void withdraw(int amount);
        if (account_balance - amount >= -5000) begin
            account_balance -= amount;
            $display("Current: withdrew %0d", amount);
        end
        else
            $display("Current: denied, overdraft limit 5000 exceeded");
    endfunction

    function void check_balance();
        $display("Current balance = %0d", account_balance);
    endfunction
endclass

program atm_test;
    savings_account sav;
    current_account cur;
    atm_operation   atm;

    initial begin
        sav = new();
        cur = new();

        sav.account_number  = 1001;
        sav.account_balance = 10000;
        cur.account_number  = 2001;
        cur.account_balance = 3000;

        atm = sav;
        atm.check_balance();
        atm.withdraw(4000);
        atm.withdraw(6000);
        atm.check_balance();

        atm = cur;
        atm.check_balance();
        atm.withdraw(6000);
        atm.withdraw(3000);
        atm.check_balance();
    end
endprogram
