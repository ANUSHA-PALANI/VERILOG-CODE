module encoder8x3 (
input [7:0]i,
output reg [2:0]x
);
always@(*)
begin
case (i)
8'b00000001 : x = 3'b000;
8'b00000010 : x = 3'b001;
8'b00000100 : x = 3'b010;
8'b00001000 : x = 3'b011;
8'b00010000 : x = 3'b100;
8'b00100000 : x = 3'b101;
8'b01000000 : x = 3'b110;
8'b10000000 : x = 3'b111;
endcase
end
endmodule