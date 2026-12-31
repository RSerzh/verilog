module demux(
	input [7:0] d,
	input [1:0] sel,
	output reg [7:0] y0,
	output reg [7:0] y1,
	output reg [7:0] y2,
	output reg [7:0] y3
);

	always @(*) begin
		y0 = 8'd0;
		y1 = 8'd0;
		y2 = 8'd0;
		y3 = 8'd0;
		case (sel)
			2'b00 : y0 = d;
			2'b01 : y1 = d;
			2'b10 : y2 = d;
			2'b11 : y3 = d;
		endcase
	end
endmodule