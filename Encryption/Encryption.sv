module Encryption #(parameter N=4)(
input clk,
input reset,
input enable,
input [0:N*32-1]PlainText'
input [0:N*32-1]Key'
output [0:N*32-1] SipheredText
);
reg [0:(32*4*(N+7))-1] ExtendedKey;
assign ExtendedKey[0:(N*32)-1]=key;
reg [0:7] RconNumber;

genvar i;

generate
for(i=0;i<(N+6);i++)begin
if(N==4)
KeyExpansion m1 (ExtendedKey[(i*32*N)+:(32*N)],ExtendedKey[((i+1)*32*N)+:(32*N)) ],clk,reset,)
always @(posedge Clk)
begin
if(reset)
begin 
RconNumber=0;
end