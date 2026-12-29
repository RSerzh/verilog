// Дешифратор который выполняет преобразование 4 битного числа в один из 16 выходов.
module dec(
	input [3:0] sel,
	output [15:0] y
);
	assign y = 16'd1 << sel;
endmodule