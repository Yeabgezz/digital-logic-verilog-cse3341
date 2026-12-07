module ReverseLogic (
   input [3:0] count,
   output UP
);

   always @ count begin
       if (count == 4'b000)
           UP = 1'b0;
       else if (count == 4'b1001)
           UP <= 1'b1;
			  
   end
endmodule
