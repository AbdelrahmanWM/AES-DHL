module Encryption128(
input [0:127] key,
input [0:127] plainText,
input clk,
input reset,
output wire [0:127] sipherText,
output reg [0:1407] extendedKey
);

reg [0:1407] text;

KeyExpansion128 module1 (.clk(clk),.reset(reset),.inkey(key),.outkey(extendedKey));
genvar i;
assign text[0:127]=plainText^key;
generate 
for(i=1;i<10;i++) begin:gen
Round module2 (clk,reset,text[((i-1)*128)+:128],extendedKey[(i*128)+:128],text[(i*128)+:128]);
end
LastRound module3 (clk,reset,text[((10-1)*128)+:128],extendedKey[(10*128)+:128],text[(10*128)+:128]);

endgenerate


assign ExtendedKey=extendedKey;

assign sipherText=text[1280:1407];
endmodule
