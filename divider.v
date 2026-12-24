module divider(
    input [3:0] A,
    input [3:0] B,
    output [3:0] Quotient,
    output [3:0] Remainder
);

assign Quotient = (B != 4'b0000) ? A / B : 4'b0000;

assign Remainder = (B != 4'b0000) ? A % B : 4'b0000;

endmodule