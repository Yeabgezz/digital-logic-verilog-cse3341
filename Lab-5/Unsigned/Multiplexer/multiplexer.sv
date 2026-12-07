module multiplexer #(
    parameter N = 8  // Parameterized width
) 
(
    input [N-1:0] input_a, input_b,  // WIDTH-bit inputs
    output [N-1:0] output_value,  // WIDTH-bit output
    input select_signal  // Select signal
);

assign output_value = (select_signal == 0) ? input_a : input_b;

endmodule