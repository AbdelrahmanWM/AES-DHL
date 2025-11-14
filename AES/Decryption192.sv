module Decryption192(

input [0:127] sipherText,
input reg [0:1663] extendedKey,
input clk,
input reset,
output wire [0:127] plainText
);

reg [0:1663] text;


genvar i;
assign text[0:127]=sipherText^extendedKey[1536:1663];
generate 

for(i=1;i<12;i++) begin:gen
invRound module2 (clk,reset,text[((i-1)*128)+:128],extendedKey[(1664-((i+1)*128))+:128],text[(i*128)+:128]);
end
invLastRound module3 (clk,reset,text[((12-1)*128)+:128],extendedKey[(1664-(13*128))+:128],text[(12*128)+:128]);

endgenerate



assign plainText=text[1536:1663];
endmodule
