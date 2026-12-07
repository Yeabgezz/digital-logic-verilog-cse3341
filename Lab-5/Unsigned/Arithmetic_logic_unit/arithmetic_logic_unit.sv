module arithmetic_logic_unit #(
    parameter N = 8  // Parameterized width
) (
    input [N:0] operand_a,  // WIDTH+1 bit operand A
    input [N-1:0] operand_b,  // WIDTH bit operand B
    output [N:0] result_value,  // WIDTH+1 bit result (includes carry)
    input operation_select  // Select signal (0 for add, 1 for subtract)
);

assign result_value = (operation_select == 0) ? (operand_a + operand_b) : (operand_a - operand_b);

endmodule