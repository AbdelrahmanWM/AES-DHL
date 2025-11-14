module KeyExpansion_256(inkey,outkey,clk,reset,RconNumber);
input clk;
input reset;
input [0:7] RconNumber;
input [0:255] inkey;
output wire [0:255] outkey;
reg [0:255] outkey_reg;
reg [0:31] key1;
reg [0:31] key11;
reg [0:31] key12;


wire [0:31] subwordkey1;
wire [0:31] subwordkey2;
subBytes m1 (.clk(clk),.reset(reset),.word(key11),.outword(subwordkey1));
subBytes m2 (.clk(clk),.reset(reset),.word(key12),.outword(subwordkey2));


//xor(keyx,subwordkey1,inkey[31:0],Rcon(RconNumber));
always @(posedge clk)
begin

key11[24:31] <=inkey[224:231];
key11[0:23] <=inkey[232:255];



key1<=(subwordkey1^Rcon(RconNumber))^inkey[0:31];
key12<=outkey[96:127];

end

assign outkey[0:31]=key1;
assign outkey[32:63]=key1^inkey[32:63];
assign outkey[64:95]=outkey[32:63]^inkey[64:95];
assign outkey[96:127]=outkey[64:95]^inkey[96:127];

assign outkey[128:159]=subwordkey2^inkey[128:159];
assign outkey[160:191]=outkey[128:159]^inkey[160:191];
assign outkey[192:223]=outkey[160:191]^inkey[192:223];
assign outkey[224:255]=outkey[192:223]^inkey[224:255];

function [0:31] Rcon(input [0:7] x);
begin
case(x)
8'h01:Rcon=32'h01000000;
8'h02:Rcon=32'h02000000;
8'h03:Rcon=32'h04000000;
8'h04:Rcon=32'h08000000;
8'h05:Rcon=32'h10000000;
8'h06:Rcon=32'h20000000;
8'h07:Rcon=32'h40000000;
8'h08:Rcon=32'h80000000;
8'h09:Rcon=32'h1b000000;
8'h10:Rcon=32'h36000000;
default:Rcon=32'h0;
endcase


end
endfunction

endmodule