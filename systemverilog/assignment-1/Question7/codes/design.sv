typedef enum {IDLE, HEADER, PAYLOAD, CRC, EOP} packet_state_e;
module seven;
    packet_state_e state;
    initial begin
        state = state.first();
        for (int i = 0; i < state.num(); i++) begin
            $display("State Value: %0d | State Name: %s", state, state.name());
            state = state.next();
        end
    end
endmodule
