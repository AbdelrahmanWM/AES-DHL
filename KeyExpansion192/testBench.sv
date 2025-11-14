module testBench();
reg clk;
reg reset;
reg [0:7] RconNumber;
reg [0:7] in;
wire [0:127] outkey;
KeyExpansion192  m1(
.clk(clk),
.reset(reset),
.RconNumber(RconNumber),
.in(in),
.outkey(outkey)
);
initial begin
clk=0;
reset=1;
reset=0;
RconNumber=8'b00000001;
 in=8'b00101011;
#30 in=8'b01111110;
#30 in=8'b00010101;
#30 in=8'b00010110;
#30 in=8'b00101000;
#30 in=8'b10101110;
#30 in=8'b11010010;
#30 in=8'b10100110;
#30 in=8'b10101011;
#30 in=8'b11110111;
#30 in=8'b00010101;
#30 in=8'b10001000;
#30 in=8'b00001001;
#30 in=8'b11001111;
#30 in=8'b01001111;
#30 in=8'b00111100;
end
always #15 clk=~clk;
endmodule