module demux2(
	input [7:0] d,
	input sel,
	output [7:0] y0,
	output [7:0] y1
);
	assign y0 = sel ? 8'd0 : d;
	assign y1 = sel ? d : 8'd0;
endmodule