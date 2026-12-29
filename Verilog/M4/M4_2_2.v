module dec8(
	input [2:0] sel,
	input 		en,
	output [7:0] y
);
	assign y = en ? (8'd1 << sel) : 8'd0;
endmodule

module M4_2_2  (
  input a0,
  input a1,
  input a2,
  input a3,
  output y0,
  output y1,
  output y2,
  output y3,
  output y4,
  output y5,
  output y6,
  output y7,
  output y8,
  output y9,
  output y10,
  output y11,
  output y12,
  output y13,
  output y14,
  output y15,
  output [3:0] decimal
);
  wire [2:0] s0;
  wire s1;
  wire [7:0] s2;
  wire s3;
  wire [7:0] s4;
  wire [3:0] s5;
  assign s5[0] = a0;
  assign s5[1] = a1;
  assign s5[2] = a2;
  assign s5[3] = a3;
  assign decimal[0] = a0;
  assign decimal[1] = a1;
  assign decimal[2] = a2;
  assign decimal[3] = a3;
  assign s0[0] = s5[0];
  assign s0[1] = s5[1];
  assign s0[2] = s5[2];
  assign s3 = s5[3];
  // dec8
  dec8 dec8_i0 (
    .sel( s0 ),
    .en( s3 ),
    .y( s4 )
  );
  assign s1 = ~ s3;
  // dec8
  dec8 dec8_i1 (
    .sel( s0 ),
    .en( s1 ),
    .y( s2 )
  );
  assign y8 = s4[0];
  assign y9 = s4[1];
  assign y10 = s4[2];
  assign y11 = s4[3];
  assign y12 = s4[4];
  assign y13 = s4[5];
  assign y14 = s4[6];
  assign y15 = s4[7];
  assign y0 = s2[0];
  assign y1 = s2[1];
  assign y2 = s2[2];
  assign y3 = s2[3];
  assign y4 = s2[4];
  assign y5 = s2[5];
  assign y6 = s2[6];
  assign y7 = s2[7];
endmodule
