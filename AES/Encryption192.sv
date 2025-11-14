module Encryption192(
input [0:191] key,
input [0:127] plainText,
input clk,
input reset,
output wire [0:127] sipherText,
output wire [0:1663] ExtendedKey
);
reg [0:1663] extendedKey;
reg [0:1663] text;

KeyExpansion192 module1 (.clk(clk),.reset(reset),.inkey(key),.outkey(extendedKey));
genvar i;
assign text[0:127]=plainText^key[0:127];
generate 
for(i=1;i<12;i++) begin:gen
Round module2 (clk,reset,text[((i-1)*128)+:128],extendedKey[(i*128)+:128],text[(i*128)+:128]);
end
LastRound module3 (clk,reset,text[((12-1)*128)+:128],extendedKey[(12*128)+:128],text[(12*128)+:128]);

endgenerate


assign ExtendedKey=extendedKey;
assign sipherText=text[1536:1663];
endmodule
