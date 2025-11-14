module test(
input [0:63] key,
input [0:63] text,
output [0:127] out,
input clk,
input reset

);
reg [0:127] Key;
reg [0:127] Text;
reg [1:0]i;


always @(posedge clk)
begin
if (reset)begin

i=0;
end
else begin
if(i<2)
begin
Key[(64*i)+:64]=key;
Text[(64*i)+:64] =text;
i=i+1;
end
end
end
Encryption128 M (Key,Text,clk,reset,out);
endmodule