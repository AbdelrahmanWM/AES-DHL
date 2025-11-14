module KeyExpansion_192(inkey,outkey,clk,reset,RconNumber);
input clk;
input reset;
input integer RconNumber;
input [0:191] inkey;
output wire [0:191] outkey;
reg [0:191] outkey_reg;
reg [0:31] key1;
reg [0:31] key11;

wire [0:31] subwordkey1;
subBytes m1 (.clk(clk),.reset(reset),.word(key11),.outword(subwordkey1));

//xor(keyx,subwordkey1,inkey[31:0],Rcon(RconNumber));
always @(posedge clk)
begin

key11[24:31] <=inkey[160:167];
key11[0:23] <=inkey[168:191];



key1<=(subwordkey1^Rcon(RconNumber))^inkey[0:31];


end

assign outkey[0:31]=key1;
assign outkey[32:63]=key1^inkey[32:63];
assign outkey[64:95]=outkey[32:63]^inkey[64:95];
assign outkey[96:127]=outkey[64:95]^inkey[96:127];
assign outkey[128:159]=outkey[96:127]^inkey[128:159];
assign outkey[160:191]=outkey[128:159]^inkey[160:191];

function [0:31] Rcon(input integer x);
begin
case(x)
1:Rcon=32'h01000000;
2:Rcon=32'h02000000;
3:Rcon=32'h04000000;
4:Rcon=32'h08000000;
5:Rcon=32'h10000000;
6:Rcon=32'h20000000;
7:Rcon=32'h40000000;
8:Rcon=32'h80000000;
9:Rcon=32'h1b000000;
10:Rcon=32'h36000000;
default:Rcon=32'h0;
endcase


end
endfunction

endmodule