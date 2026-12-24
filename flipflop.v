module flipflop(
input rst,clk,
input d,
output reg q
);
always@ (posedge clk)
begin
if (rst==1)
begin
q=d;
end
else
begin
q=0;
end
end
endmodule