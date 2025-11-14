module testBench();
reg clk;
reg reset;
reg [0:7] RconNumber;
reg[7:0] in;
reg [0:255] inkey;
wire [0:255] outkey;
int i;
Key_Expansion m1(
.clk(clk),
.reset(reset),
.RconNumber(RconNumber),
.inkey(inkey),
.outkey(outkey)
);
initial begin
clk=0;
reset=0;
RconNumber=1;
i=0;

inkey=256'h000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f;
clk=1;
end
always #15 clk=~clk;
endmodule