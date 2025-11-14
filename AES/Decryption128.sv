module Decryption128(

input [0:127] sipherText,
input reg [0:1407] extendedKey,
input clk,
input reset,
output wire [0:127] plainText
);

reg [0:1407] text;



genvar i;
assign text[0:127]=sipherText^extendedKey[1280:1407];
generate 

for(i=1;i<10;i++) begin:gen
invRound module2 (clk,reset,text[((i-1)*128)+:128],extendedKey[(1408-((i+1)*128))+:128],text[(i*128)+:128]);
end
invLastRound module3 (clk,reset,text[((10-1)*128)+:128],extendedKey[(1408-(11*128))+:128],text[(10*128)+:128]);

endgenerate



assign plainText=text[1280:1407];
endmodule
