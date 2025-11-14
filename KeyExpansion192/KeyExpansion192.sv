module KeyExpansion192
#(parameter NK=4)
(clk,reset,RconNumber,in,outkey);

input clk;
input reset;
input [0:7] RconNumber;
input [0:7] in;
reg [0:NK*32-1] inkey;
output wire [0:NK*32-1] outkey;
reg [0:NK*32-1] inkey2;
reg [0:NK*32-1] outkey_reg;
reg [0:31] key1;
reg [0:31] key11;
int i;
reg start;
wire [0:31] subwordkey1;
subBytes m1 (.clk(clk),.reset(reset),.word(key11),.outword(subwordkey1));

//xor(keyx,subwordkey1,inkey[31:0],Rcon(RconNumber));
always @ (posedge clk)begin
if(reset)begin
i=0;
inkey=0;
//outkey=0;
end
else begin
if(i<NK*8)
begin
start=0;
inkey[(8*i)+:8]=in;
i=i+1;
end
else 
start=1;
end
end

always @(posedge clk)
begin
if(start==1)begin
inkey2=inkey;
key11[24:31] <=inkey[(NK*24+(NK-4)*8)+:7];
key11[0:23] <=inkey[(NK*26+(NK-4)*6)+:23];


key1<=(subwordkey1^Rcon(RconNumber))^inkey2[0:31];
end

end

assign outkey[0:31]=key1;
assign outkey[32:63]=key1^inkey2[32:63];
assign outkey[64:95]=outkey[32:63]^inkey2[64:95];
assign outkey[96:127]=outkey[64:95]^inkey2[96:127];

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





