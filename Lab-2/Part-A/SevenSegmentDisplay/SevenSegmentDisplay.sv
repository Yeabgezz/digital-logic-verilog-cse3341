module SevenSegmentDisplay(
    input [3:0] hexInput,
    output reg [6:0] segmentOutput
);

always_comb begin
    case (hexInput)
        4'h0: segmentOutput = 7'b1000000; // Corresponding to '0'
        4'h1: segmentOutput = 7'b1111001; // Corresponding to '1'
        4'h2: segmentOutput = 7'b0100100; // Corresponding to '2'
        4'h3: segmentOutput = 7'b0110000; // Corresponding to '3'
        4'h4: segmentOutput = 7'b0011001; // Corresponding to '4'
        4'h5: segmentOutput = 7'b0010010; // Corresponding to '5'
        4'h6: segmentOutput = 7'b0000010; // Corresponding to '6'
        4'h7: segmentOutput = 7'b1111000; // Corresponding to '7'
        4'h8: segmentOutput = 7'b0000000; // Corresponding to '8'
        4'h9: segmentOutput = 7'b0010000; // Corresponding to '9'
        4'hA: segmentOutput = 7'b0001000; // Corresponding to 'A'
        4'hB: segmentOutput = 7'b0000011; // Corresponding to 'B'
        4'hC: segmentOutput = 7'b1000110; // Corresponding to 'C'
        4'hD: segmentOutput = 7'b0100001; // Corresponding to 'D'
        4'hE: segmentOutput = 7'b0000110; // Corresponding to 'E'
        4'hF: segmentOutput = 7'b0001110; // Corresponding to 'F'
        default: segmentOutput = 7'b1111111; // Turn off all segments for other values
    endcase
end

endmodule
