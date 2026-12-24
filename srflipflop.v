module srflipflop(
input rst,clk,
input s,r,
output reg q
);
always@ (posedge clk)
begin
if (rst==1)begin
if (s==0 && r==0)
begin
q=q;
end
else if (s==0 && r==1)
begin
q=1;
end
else if (s==1 && r==0)
begin
q=1'bx;
end
else if (s==1 && r==1)
begin
q=1'bx;
end
end
end
endmodule