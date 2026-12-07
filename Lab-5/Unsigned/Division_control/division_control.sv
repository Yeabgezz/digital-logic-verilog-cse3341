module division_control (
    input clock,  // Active-high clock
    input start,  // Start pulse
    input remainder_sign,  // Sign from ALU operation
    output logic add_sub,  // Select add/subtract
    output logic load_divisor,  // Enable load divisor register
    output logic load_remainder,  // Enable load remainder register
    output logic load_quotient,  // Enable load quotient register
    output logic shift_remainder,  // Enable remainder register shift
    output logic shift_quotient,  // Enable quotient register shift
    output logic division_done,  // Algorithm done indicator
    output logic [2:0] cycle_count,
    output logic quotient_bit
);

// State definitions
parameter INIT_STATE = 4'h0;
parameter ADD_STATE = 4'h1;
parameter SUB_RESTORE_STATE_1 = 4'h2;
parameter SUB_RESTORE_STATE_2 = 4'h3;
parameter SHIFT_STATE_1 = 4'h4;
parameter SHIFT_STATE_2 = 4'h5;
parameter SHIFT_STATE_3 = 4'h6;
parameter SHIFT_STATE_4 = 4'h7;
parameter RESTORE_STATE = 4'h8;
parameter DONE_STATE = 4'h9;

reg [3:0] current_state;

// Decode state variable for Moore model outputs
assign load_remainder = ((current_state == INIT_STATE) || (current_state == SUB_RESTORE_STATE_2) || (current_state == SUB_RESTORE_STATE_1) || (current_state == ADD_STATE) || (current_state == RESTORE_STATE)) ? 1'b1 : 1'b0;
assign load_divisor = (current_state == INIT_STATE) ? 1'b1 : 1'b0;
assign load_quotient = (current_state == INIT_STATE) ? 1'b1 : 1'b0;
assign add_sub = ((current_state == ADD_STATE) || (current_state == RESTORE_STATE)) ? 1'b0 : 1'b1;
assign shift_remainder = ((current_state == SHIFT_STATE_1) || (current_state == SHIFT_STATE_2)) ? 1'b1 : 1'b0;
assign shift_quotient = ((current_state == SHIFT_STATE_1) || (current_state == SHIFT_STATE_2) || (current_state == SHIFT_STATE_3) || (current_state == SHIFT_STATE_4)) ? 1'b1 : 1'b0;
assign quotient_bit = ((current_state == SHIFT_STATE_1) || (current_state == SHIFT_STATE_3)) ? 1'b0 : 1'b1;
assign division_done = (current_state == DONE_STATE) ? 1'b1 : 1'b0;

// Counter for number of iterations
initial current_state = INIT_STATE;

always @(posedge clock) begin
    if (current_state == INIT_STATE)
        cycle_count = 0;
    else if ((current_state == SHIFT_STATE_1) || (current_state == SHIFT_STATE_2)) begin
        if (cycle_count == 7)
            cycle_count = 0;
        else
            cycle_count = cycle_count + 1;
    end
end

// State transitions
always @(posedge clock) begin
    case (current_state)
        DONE_STATE: if (start == 1'b1) current_state = INIT_STATE; else current_state = DONE_STATE;
        INIT_STATE: current_state = SUB_RESTORE_STATE_1;
        SUB_RESTORE_STATE_1: if (remainder_sign == 1'b1) current_state = SHIFT_STATE_1; else current_state = SHIFT_STATE_2;
        SUB_RESTORE_STATE_2: if (cycle_count == 0) begin
            if (remainder_sign == 1'b0) current_state = SHIFT_STATE_4; else current_state = RESTORE_STATE;
        end else if (remainder_sign == 1'b1) current_state = SHIFT_STATE_1; else current_state = SHIFT_STATE_2;
        ADD_STATE: if (cycle_count == 0) begin
            if (remainder_sign == 1'b0) current_state = SHIFT_STATE_4; else current_state = RESTORE_STATE;
        end else if (remainder_sign == 1'b1) current_state = SHIFT_STATE_1; else current_state = SHIFT_STATE_2;
        SHIFT_STATE_1: current_state = ADD_STATE;
        SHIFT_STATE_2: current_state = SUB_RESTORE_STATE_2;
        SHIFT_STATE_3: current_state = DONE_STATE;
        SHIFT_STATE_4: current_state = DONE_STATE;
        RESTORE_STATE: current_state = SHIFT_STATE_3;
    endcase
end

endmodule