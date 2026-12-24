module adder(
    input [3:0] A,
    input [3:0] B,
    output [4:0] Sum
);

wire [3:0] C;
wire [3:0] P;
wire [3:0] G;

assign P = A ^ B;
assign G = A & B;

assign C[0] = G[0];
assign C[1] = G[1] | (P[1] & C[0]);
assign C[2] = G[2] | (P[2] & C[1]);
assign C[3] = G[3] | (P[3] & C[2]);

assign Sum[0] = P[0];
assign Sum[1] = P[1] ^ C[0];
assign Sum[2] = P[2] ^ C[1];
assign Sum[3] = P[3] ^ C[2];
assign Sum[4] = C[3];

endmodule