module shift_register #(
    parameter N = 8
) 
(
    input [N-1:0] parallel_input,  // Parallel inputs
    output reg [N-1:0] register_output,  // Register outputs
    input clock,  // Clock (active high)
    input load_enable,  // Synchronous load select
    input shift_enable,  // Synchronous shift select
    input serial_input  // Serial shift input
);

always @(posedge clock) begin
    if (load_enable == 1'b1)
        register_output = parallel_input;  // Synchronous load
    else if (shift_enable == 1'b1)
        register_output = {register_output[N-2:0], serial_input};  // Synchronous left shift
    else
        register_output = register_output;  // Default hold state
end

endmodule