module fulladder (
input [2:0] i,
output reg [1:0]x
);
always@ (*)
begin
case(i)
3'b000 : x = 2'b00;
3'b001 : x = 2'b10;
3'b010 : x = 2'b10;
3'b011 : x = 2'b01;
3'b100 : x = 2'b10;
3'b101 : x = 2'b01;
3'b110 : x = 2'b01;
3'b111 : x = 2'b11;
endcase
end
endmodule