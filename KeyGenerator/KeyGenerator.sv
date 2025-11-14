module KeyGenerator
(inkey,outkey);
input [127:0] inkey;
output wire [127:0] outkey;
assign outkey[31:0]=
