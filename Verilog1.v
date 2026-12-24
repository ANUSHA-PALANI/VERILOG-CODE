module addercalc(
    input [3:0] A,B,
    output [7:0] SUM
);

wire [3:0] c;
wire [3:0] s;

assign c[0] = A[0] & B[0];
assign s[0] = A[0] ^ B[0];

assign s[1] = A[1] ^ B[1] ^ c[0];
assign c[1] = (A[1]&B[1]) | (c[0]&(A[1]^B[1]));

assign s[2] = A[2] ^ B[2] ^ c[1];
assign c[2] = (A[2]&B[2]) | (c[1]&(A[2]^B[2]));

assign s[3] = A[3] ^ B[3] ^ c[2];
assign c[3] = (A[3]&B[3]) | (c[2]&(A[3]^B[3]));

assign SUM = {3'b000,c[3],s};

endmodule
module subtcalc(
    input [3:0] A,B,
    output [7:0] DIFF
);

wire [3:0] d;
wire [4:0] c;
wire [3:0] NB;

assign NB = ~B;
assign c[0] = 1'b1;

assign d[0] = A[0] ^ NB[0] ^ c[0];
assign c[1] = (A[0]&NB[0]) | (c[0]&(A[0]^NB[0]));

assign d[1] = A[1] ^ NB[1] ^ c[1];
assign c[2] = (A[1]&NB[1]) | (c[1]&(A[1]^NB[1]));

assign d[2] = A[2] ^ NB[2] ^ c[2];
assign c[3] = (A[2]&NB[2]) | (c[2]&(A[2]^NB[2]));

assign d[3] = A[3] ^ NB[3] ^ c[3];
assign c[4] = (A[3]&NB[3]) | (c[3]&(A[3]^NB[3]));

assign DIFF = c[4] ? {4'b0000,d} : {4'b1111,d};

endmodule
module multiplycalc(
    input [3:0] A,B,
    output [7:0] PROD
);

wire [7:0] p0,p1,p2,p3;
wire [7:0] s1,s2;

assign p0 = A & {4{B[0]}};
assign p1 = (A & {4{B[1]}}) << 1;
assign p2 = (A & {4{B[2]}}) << 2;
assign p3 = (A & {4{B[3]}}) << 3;

assign s1 = p0 + p1;
assign s2 = s1 + p2;
assign PROD = s2 + p3;
endmodule
module divisoncalc(
    input [3:0] A,B,
    output [7:0] QUOT
);

reg [3:0] quotient;
reg [4:0] remainder;
integer i;

always @(*) 
begin
    quotient = 4'b0000;
    remainder = 5'b00000;

    if(B != 0)
    begin
        for(i=3; i>=0; i=i-1)
        begin
            remainder = {remainder[3:0],A[i]};

            if(remainder >= {1'b0,B})
            begin
                remainder = remainder - {1'b0,B};
                quotient[i] = 1'b1;
            end
        end
    end
end

assign QUOT = {4'b0000,quotient};

endmodule
module topmodulecalc(
    input [3:0] A,
    input [3:0] B,
    input [1:0] sel,
    output reg [7:0] result
);

wire [7:0] sum;
wire [7:0] diff;
wire [7:0] prod;
wire [7:0] quot;

// Addition module
addition ADD(
    .A(A),
    .B(B),
    .SUM(sum)
);

// Subtraction module
subtraction SUB(
    .A(A),
    .B(B),
    .DIFF(diff)
);

// Multiplication module
multiplication MUL(
    .A(A),
    .B(B),
    .PROD(prod)
);

// Division module
division DIV(
    .A(A),
    .B(B),
    .QUOT(quot)
);

// Operation selection
always @(*)
begin
    case(sel)

        2'b00: result = sum;
        2'b01: result = diff;
        2'b10: result = prod;
        2'b11: result = quot;

        default: result = 8'b00000000;

    endcase
end

endmodule