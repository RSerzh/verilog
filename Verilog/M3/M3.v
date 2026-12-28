// Пример мультиплексора через assign
module m3(
	input [7:0] a, b,
	input sel,
	output [7:0] y
);
	assign y = sel ? b : a;
endmodule