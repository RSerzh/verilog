module ports8(
    input  [7:0] a,
    output [7:0] x,
    output [7:0] y,
	output [7:0] m
);
    assign x = a ^ 8'hF0;
    assign y = 8'd5;
	assign m = 8'b00001111 & a;
endmodule