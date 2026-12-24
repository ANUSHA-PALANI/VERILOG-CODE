module subtractor(
    input [3:0] A,
    input [3:0] B,
    output [3:0] Diff,
    output Borrow
);

wire [3:0] NB;
wire [3:0] P;
wire [3:0] G;
wire [4:0] C;

assign NB = ~B;
assign P = A ^ NB;
assign G = A & NB;

assign C[0] = 1'b1;

assign C[1] = G[0] | (P[0] & C[0]);
assign C[2] = G[1] | (P[1] & C[1]);
assign C[3] = G[2] | (P[2] & C[2]);
assign C[4] = G[3] | (P[3] & C[3]);

assign Diff = P ^ C[3:0];
assign Borrow = ~C[4];

endmodule