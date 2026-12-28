// Пример мультиплексора через always
module m3(
	input [7:0] a, b,
	input sel,
	output reg [7:0] y
);

	always @(*) begin
		if(sel) y = b;
		else y = a;
	end

endmodule