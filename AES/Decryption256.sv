module Decryption256(

input [0:127] sipherText,
input reg [0:1919] extendedKey,
input clk,
input reset,
output wire [0:127] plainText
);

reg [0:1919] text;


genvar i;
assign text[0:127]=sipherText^extendedKey[1792:1919];
generate 


for(i=1;i<14;i++) begin:gen
invRound module2 (clk,reset,text[((i-1)*128)+:128],extendedKey[(1920-((i+1)*128))+:128],text[(i*128)+:128]);
end
invLastRound module3 (clk,reset,text[((14-1)*128)+:128],extendedKey[(1920-(15*128))+:128],text[(14*128)+:128]);

endgenerate



assign plainText=text[1792:1919];
endmodule
