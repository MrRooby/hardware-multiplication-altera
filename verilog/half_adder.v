module half_adder (
	input a,
	input b,
	output s,
	output carry
);

assign {carry, s} = a + b;

endmodule