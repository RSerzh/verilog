// latch - защёлка. Пример того, как может получиться защёлка, если не прописать в мультиплексоре ветку else.
module m3(
	input [7:0] a,
	input en,
	output reg [7:0] y
);
	always @(*) begin
		if (en) y = a; // если не указать ветку else то образуется защёлка (память)
		// else y = 8'd0;
	end
endmodule