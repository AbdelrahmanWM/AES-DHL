module Encryption256(
input [0:255] key,
input [0:127] plainText,
input clk,
input reset,
output wire [0:127] sipherText,
output wire [0:1919] ExtendedKey
);
reg [0:1919] extendedKey;
reg [0:1919] text;

KeyExpansion256 module1 (.clk(clk),.reset(reset),.inkey(key),.outkey(extendedKey));
genvar i;
assign text[0:127]=plainText^key[0:127];
generate 
for(i=1;i<14;i++) begin:gen
Round module2 (clk,reset,text[((i-1)*128)+:128],extendedKey[(i*128)+:128],text[(i*128)+:128]);
end
LastRound module3 (clk,reset,text[1664:1791],extendedKey[1792:1919],text[1792:1919]);


endgenerate

assign ExtendedKey=extendedKey;
assign sipherText=text[1792:1919];


endmodule
