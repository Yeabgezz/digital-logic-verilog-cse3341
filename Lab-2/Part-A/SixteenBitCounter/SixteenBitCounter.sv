module SixteenBitCounter (
    input  logic clock,      // Clock input
    input  logic reset,      // Reset input
    output logic [15:0] count // 16-bit counter output
);

    // Internal register to hold the counter value
    logic [15:0] counter;

    // Function to update the counter value
    function void incrementCounter;
        if (!reset) begin
            counter <= 16'b0;   // Reset the counter to 0
        end else begin
            counter <= counter + 1; // Increment the counter on each rising edge of the clock
        end
    endfunction

    // Clock-triggered process to call the incrementCounter function
    always_ff @(posedge clock, negedge reset) begin
        incrementCounter();
    end

    // Assign the counter value to the output
    assign count = counter;

endmodule
