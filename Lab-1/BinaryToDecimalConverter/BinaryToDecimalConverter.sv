module BinaryToDecimalConverter
(
   input [3:0] BinaryInput,
   output logic [0:9] DecimalOutput
);
   always_comb begin
       case (BinaryInput)
           4'b0000: DecimalOutput = 10'b0000000001;
           4'b0001: DecimalOutput = 10'b0000000010;
           4'b0010: DecimalOutput = 10'b0000000100;
           4'b0011: DecimalOutput = 10'b0000001000;
           4'b0100: DecimalOutput = 10'b0000010000;
           4'b0101: DecimalOutput = 10'b0000100000;
           4'b0110: DecimalOutput = 10'b0001000000;
           4'b0111: DecimalOutput = 10'b0010000000;
           4'b1000: DecimalOutput = 10'b0100000000;
           4'b1001: DecimalOutput = 10'b1000000000;
           default: DecimalOutput = 10'b0000000000;
       endcase
   end
endmodule
