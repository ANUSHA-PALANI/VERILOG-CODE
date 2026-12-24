module multiplier(
    input [3:0] A,
    input [3:0] B,
    output [7:0] Product
);

wire [3:0] PP0, PP1, PP2, PP3;

assign PP0 = A & {4{B[0]}};
assign PP1 = A & {4{B[1]}};
assign PP2 = A & {4{B[2]}};
assign PP3 = A & {4{B[3]}};

assign Product =
      {4'b0000, PP0}
    + {3'b000, PP1, 1'b0}
    + {2'b00, PP2, 2'b00}
    + {1'b0, PP3, 3'b000};

endmodule