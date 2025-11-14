module AES #(parameter N=4) (
input clk,
input reset,
input [0:127] plainText,
input [0:255] key,

output [0:127] sipherText,
output reg [0:127] plainText2
);
//defparam N=4;
reg [0:127] key1;
reg [0:191] key2;
reg [0:255] key3;
reg [0:1407] Ekey1;
reg [0:1663] Ekey2;
reg [0:1919] Ekey3;
generate 
if(N==4) begin:gen
assign key1=key[128:255];
Encryption128 m1 (key1,plainText,clk,reset,sipherText,Ekey1);
Decryption128 m11 (sipherText,Ekey1,clk,reset,plainText2);

end
else if(N==6) begin :gen
assign key2=key[64:255];
Encryption192 m2 (key2,plainText,clk,reset,sipherText,Ekey2);
Decryption192 m22 (sipherText,Ekey2,clk,reset,plainText2);
end
else if(N==8) begin :gen
assign key3=key;
Encryption256 m3 (key3,plainText,clk,reset,sipherText,Ekey3);
Decryption256 m33 (sipherText,Ekey3,clk,reset,plainText2);
end
endgenerate
endmodule
