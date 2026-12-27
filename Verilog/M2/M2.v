module fields(
	input [15:0] instr,
	output [7:0] lowByte,
	output [7:0] highByte,
	output [2:0] three, // Младшие три бита
	output [7:0] extendThree, // Расширение трёх битов до байта
	output zero,
	output parity
);

	assign lowByte = instr[7:0];
	assign highByte = instr[15:8];
	assign three = instr[2:0];
	assign extendThree = {5'b00000, three};
	
	// Это как пример
	//assign imm = {{8{instr[7]}}, instr[7:0]};
	
	assign zero = ~|lowByte; // Индикация 0
	assign parity  = ^instr; // Индикация чётности числа
endmodule