class vehicle;
    string name;
    int speed;
    int fuel_capacity;

    function void display();
        $display("Vehicle Name   : %s", name);
        $display("Speed          : %0d km/h", speed);
        $display("Fuel Capacity  : %0d L", fuel_capacity);
    endfunction
endclass

class car extends vehicle;
    int num_doors;
    function void display();
        super.display();
        $display("Number of Doors : %0d", num_doors);
    endfunction
endclass

class bike extends vehicle;
    int num_wheels;
    function void display();
        super.display();
        $display("Number of Wheels : %0d", num_wheels);
    endfunction
endclass

program vehicle_test;
    car c;
    bike b;
    initial begin
        c = new();
        b = new();
        c.name = "Sedan";
        c.speed = 180;
        c.fuel_capacity = 50;
        c.num_doors = 4;
        b.name = "Sports Bike";
        b.speed = 220;
        b.fuel_capacity = 15;
        b.num_wheels = 2;
        $display("----- Car Details -----");
        c.display();
        $display("----- Bike Details -----");
        b.display();
    end
endprogram
