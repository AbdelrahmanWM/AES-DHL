module KeyExpansionTest(in,clk,reset,out2); 
input [0:7] in;
input clk;
input reset;
output wire out2;
reg [0:255] inp;
reg [0:255] inp2;
wire [0:255] out;
reg [0:7] RconNumber;

int o;
reg start;

KeyExpansion_256 m3(.clk(clk),.reset(reset),.inkey(inp2),.outkey(out),.RconNumber(RconNumber));

always @(posedge clk)begin
if(reset==0)begin 
o=0;

end
else begin
start=0;
if(o<32) begin
inp[(o*8)+:8]=in;
o+=1;
RconNumber=8'b00000001;

end
else begin
start=1;
end
end
end
always @(posedge clk)
 begin
 if(start==1)
 inp2=inp;
 end
assign out2=(out==256'hA573C29FA176C498A97FCE93A572C09C1651A8CD0244BEDA1A5DA4C10640BADE)?1:0;
endmodule
