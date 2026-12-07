module DecadeUpDown #(parameter N = 4)
(
    input CLK, CLEAR, UP,
    output logic [N-1:0] COUNT // COUNT is defined as an N-bit register
);

always_ff @(posedge CLK, negedge CLEAR) // trigger on clock or clear
    if (CLEAR == 0)
        COUNT <= 0; // COUNT is loaded with binary all 0's
    else if (UP == 0)
        COUNT <= COUNT + 1'b1; // count up
    else
        COUNT <= COUNT - 1'b1; // count down

endmodule
