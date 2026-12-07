module binary_to_twos_complement_dividend (
    input [15:0] binary_dividend,
    output reg [15:0] twos_complement_dividend
);

always @(binary_dividend) begin
    if (binary_dividend[15] == 1'b0) // Positive number
        twos_complement_dividend = binary_dividend;
    else // Negative number
        twos_complement_dividend = (~binary_dividend + 1'b1); // Calculate two's complement
end

endmodule