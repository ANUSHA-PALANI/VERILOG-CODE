module calculator_top(
    input [3:0] A,
    input [3:0] B,
    input [1:0] SEL,
    output reg [7:0] Result
);

wire [4:0] Sum;
wire [3:0] Diff;
wire Borrow;

wire [7:0] Product;

wire [3:0] Quotient;
wire [3:0] Remainder;

adder U1(
    .A(A),
    .B(B),
    .Sum(Sum)
);

subtractor U2(
    .A(A),
    .B(B),
    .Diff(Diff),
    .Borrow(Borrow)
);

multiplier U3(
    .A(A),
    .B(B),
    .Product(Product)
);

divider U4(
    .A(A),
    .B(B),
    .Quotient(Quotient),
    .Remainder(Remainder)
);

always @(*) begin

    case(SEL)

        2'b00:
            Result = {3'b000, Sum};

        2'b01:
            Result = {4'b0000, Diff};

        2'b10:
            Result = Product;

        2'b11:
            Result = {4'b0000, Quotient};

        default:
            Result = 8'b00000000;

    endcase

end

endmodule