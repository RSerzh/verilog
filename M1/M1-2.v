module prt(input[7:0] x, input[7:0] y, output e, output a, output b);
	assign e = x == y;
	assign a = x > y;
	assign b = x < y;
endmodule