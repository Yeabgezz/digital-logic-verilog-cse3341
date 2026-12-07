module Eight_Bit_Divider (
    input [7:0] input_data,
    input clock,
    input start,
    input load_dividend_low, load_dividend_high, load_divisor, reset,
    output [15:0] output_display,
    output done
);

    // Temporary registers to hold hexadecimal values for display
    logic [7:0] hex_0_1, hex_2_3, hex_4_5;
    logic [3:0] hex_5_in, hex_4_in, hex_3_in, hex_2_in, hex_1_in, hex_0_in;

    // Registers to hold dividend, divisor, and intermediate values
    logic [7:0] cycle_count;
    logic [15:0] dividend_word;
    logic [7:0] divisor_word;
    logic [15:0] dividend_twos_comp;
    logic [7:0] divisor;
    logic [7:0] quotient_final;
    logic [7:0] quotient;
    logic [7:0] remainder_final;
    logic [7:0] remainder;
    logic [2:0] cycle_counter;
    logic result_negate;

    // Temporary registers for ALU and shift operations
    logic [8:0] alu_result;
    logic alu_carry;
    logic [8:0] mux_output;
    logic [8:0] mux_input;
    logic [8:0] remainder_reg;
    logic [7:0] quotient_reg;
    logic [7:0] divisor_reg;

    // Control signals
    logic remainder_load;
    logic quotient_load;
    logic divisor_load;
    logic remainder_shift;
    logic quotient_shift;
    logic alu_add_sub;
    logic quotient_bit;

    // Function to calculate the two's complement of a 16-bit binary number
    function automatic [15:0] twos_complement_16bit(input [15:0] binary_value);
        twos_complement_16bit = {~binary_value[15], binary_value[14:0]};
    endfunction

    // Function to calculate the two's complement of an 8-bit binary number based on the result_negate value
    function automatic [7:0] twos_complement_8bit(input [7:0] binary_value, input result_negate);
        if (result_negate)
            twos_complement_8bit = ~binary_value + 1'b1;
        else
            twos_complement_8bit = binary_value;
    endfunction

    // Load the lower 8 bits of the dividend
    NbitRegisterWclear #(.WIDTH(8)) load_dividend_low_reg (
        .D(input_data),
        .Q(dividend_word[7:0]),
        .CLK(load_dividend_low),
        .CLR(reset)
    );

    // Load the upper 8 bits of the dividend
    NbitRegisterWclear #(.WIDTH(8)) load_dividend_high_reg (
        .D(input_data),
        .Q(dividend_word[15:8]),
        .CLK(load_dividend_high),
        .CLR(reset)
    );

    // Load the divisor
    NbitRegisterWclear #(.WIDTH(8)) load_divisor_reg (
        .D(input_data),
        .Q(divisor),
        .CLK(load_divisor),
        .CLR(reset)
    );

    // Calculate the two's complement of the dividend
    assign dividend_twos_comp = twos_complement_16bit(dividend_word);

    // Determine if the result needs to be negated
    assign result_negate = (dividend_word[15] ^ divisor[7]);

    // Concatenate the cycle counter with zeros for display
    assign cycle_count = {5'b0, cycle_counter};

    // Extract the remainder from the intermediate register
    assign remainder = remainder_reg[7:0];

    // Prepare the mux input with sign-extension
    assign mux_input = {1'b0, dividend_twos_comp[15:8]};

    // Extract the quotient from the intermediate register
    assign quotient = quotient_reg;

    // Mux to select between ALU output and mux input based on quotient_load
    assign mux_output = quotient_load ? mux_input : alu_result;

    // Multiplexer instance
    mux #(.WIDTH(9)) mux_inst (alu_result, mux_input, mux_output, quotient_load);

    // Shift register for intermediate remainder
    shiftreg #(.WIDTH(9)) remainder_reg_inst (mux_output, remainder_reg, clock, remainder_load, remainder_shift, quotient_reg[7]);

    // Shift register for quotient
    shiftreg #(.WIDTH(8)) quotient_reg_inst (dividend_twos_comp[7:0], quotient_reg, clock, quotient_load, quotient_shift, quotient_bit);

    // Shift register for divisor
    shiftreg #(.WIDTH(8)) divisor_reg_inst (divisor, divisor_reg, clock, divisor_load, 1'b0, 1'b0);

    // ALU instance for addition/subtraction
    alu #(.WIDTH(8)) alu_inst (remainder_reg, divisor_reg, alu_result, alu_add_sub);

    // Control unit instance
    dcontrol control_unit (clock, start, alu_result[8], alu_add_sub, divisor_load, remainder_load, quotient_load, remainder_shift, quotient_shift, done, cycle_counter, quotient_bit);

    // Calculate the two's complement of the quotient based on the result_negate value
    assign quotient_final = twos_complement_8bit(quotient, result_negate);

    // Assign hexadecimal values for display based on start signal
    assign hex_5_in = (start == 1) ? dividend_word[15:12] : cycle_count[7:4];
    assign hex_4_in = (start == 1) ? dividend_word[11:8] : cycle_count[3:0];
    assign hex_3_in = (start == 1) ? dividend_word[7:4] : quotient_final[7:4];
    assign hex_2_in = (start == 1) ? dividend_word[3:0] : quotient_final[3:0];
    assign hex_1_in = (start == 1) ? divisor[7:4] : remainder[7:4];
    assign hex_0_in = (start == 1) ? divisor[3:0] : remainder[3:0];

    // Concatenate hexadecimal values for display
    assign hex_0_1 = {hex_0_in, hex_1_in};
    assign hex_2_3 = {hex_2_in, hex_3_in};
    assign hex_4_5 = {hex_4_in, hex_5_in};

    // Assign concatenated hexadecimal values to output
    assign output_display = {hex_0_1, hex_2_3};

endmodule