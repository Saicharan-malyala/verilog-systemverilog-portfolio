typedef enum {RED, YELLOW, GREEN} traffic_light_e;
module six;
    traffic_light_e light;
    initial begin
        light = traffic_light_e'(1);
        $display("Valid cast (1)       -> Name: %s, Value: %0d", light.name(), light);
        light = traffic_light_e'(3);
        $display("Out-of-bounds cast (3)-> Name: %s, Value: %0d", light.name(), light);
    end
endmodule
