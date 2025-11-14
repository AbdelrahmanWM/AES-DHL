module test(
input [0:63] key,
input [0:63] text,
output [0:127] out,
input clk,
input reset

);
reg [0:255] Key;
reg [0:127] Text;
reg [1:0]i;
reg [2:0] j;
always @(posedge clk) begin
if(reset)
j=0;

else if( j<4)
begin

Key[(64*j)+:64]<=key;

j=j+1;
end

end

always @(posedge clk)
begin
if (reset)

i=0;
else if(i<2)
begin

Text[(64*i)+:64] <=text;
i=i+1;

end
end

Encryption256 M (Key,Text,clk,reset,out);
endmodule