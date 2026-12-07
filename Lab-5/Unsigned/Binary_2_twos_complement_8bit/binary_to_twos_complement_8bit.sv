module binary_to_twos_complement_8bit (
    input [7:0] binary_value,
    output reg [7:0] twos_complement_value
);

always @(binary_value) begin
    if (binary_value[7] == 1'b0) // Positive number
        twos_complement_value = binary_value;
    else // Negative number
        twos_complement_value = (~binary_value + 1'b1); // Calculate two's complement
end

endmodule