module binary_to_twos_complement (
    input negate_result,
    input [15:0] binary_value,
    output reg [15:0] twos_complement_value
);

always @(binary_value) begin
    if (negate_result == 1'b1) // Negative result - dividend and divisor MSB differs
        twos_complement_value = (~binary_value + 1'b1); // Calculate two's complement
    else // Sign is the same, no need to convert
        twos_complement_value = binary_value; // Assign the binary value as is
end

endmodule