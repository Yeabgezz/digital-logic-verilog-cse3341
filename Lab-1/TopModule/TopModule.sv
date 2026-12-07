module TopModule 
(
    input Clock50, OnOff, Reset,
    output [6:0] HEX0,
    output [9:0] LEDR
);

    logic ClockOut, SlowClock, CountUp;
    logic [3:0] Count;
    logic [3:0] CountOut;

	OnOffToggle OnOffToggle_inst
	(
		.OnOff(OnOff) ,	// input  OnOff_sig
		.IN(Clock50) ,		// input  IN_sig
		.OUT(ClockOut) 	// output  OUT_sig
	);

	ClockDivider #(50000000,32) ClockDivider_inst
	(
		.CLK(ClockOut) ,	// input  CLK_sig
		.CLEAR(Reset) ,	// input  CLEAR_sig
		.OUT(SlowClock) 	// output  OUT_sig
	);

	DecadeUpDown #(4)  DecadeUpDown_inst
	(
		.CLK(SlowClock) ,	// input  CLK_sig
		.CLEAR(Reset) ,	// input  CLEAR_sig
		.UP(CountUp) ,		// input  UP_sig
		.COUNT(CountOut) 	// output [(N-1):0] COUNT_sig
	);
	 
	ReverseLogic ReverseLogic_inst
	(
		.count(CountOut) ,	// input [3:0] count_sig
		.UP(CountUp) 			// output  UP_sig
	);

	BinaryToDecimalConverter BinaryToDecimalConverter_inst
	(
		.BinaryInput(CountOut) ,	// input [3:0] BinaryInput_sig
		.DecimalOutput(LEDR) 	// output [0:9] DecimalOutput_sig
	);

	BinaryToSevenConverter BinaryToSevenConverter_inst
	(
		.BinaryInput(CountOut) ,	// input [3:0] BinaryInput_sig
		.SevenSegmentOutput(HEX0) 	// output [6:0] SevenSegmentOutput_sig
	);

endmodule
