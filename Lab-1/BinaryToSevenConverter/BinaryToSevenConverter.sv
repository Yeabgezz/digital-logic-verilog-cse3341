module BinaryToSevenConverter
(
   input [3:0] BinaryInput,
   output [6:0] SevenSegmentOutput
);
   always_comb begin
       case (BinaryInput)
           4'b0000: SevenSegmentOutput = 7'b1000000; // 0
           4'b0001: SevenSegmentOutput = 7'b1111001; // 1
           4'b0010: SevenSegmentOutput = 7'b0100100; // 2
           4'b0011: SevenSegmentOutput = 7'b0110000; // 3
           4'b0100: SevenSegmentOutput = 7'b0011001; // 4
           4'b0101: SevenSegmentOutput = 7'b0010010; // 5
           4'b0110: SevenSegmentOutput = 7'b0000010; // 6
           4'b0111: SevenSegmentOutput = 7'b1111000; // 7
           4'b1000: SevenSegmentOutput = 7'b0000000; // 8
           4'b1001: SevenSegmentOutput = 7'b0011000; // 9
			default: SevenSegmentOutput = 7'b0000000; // Blank or invalid
       endcase
   end
endmodule