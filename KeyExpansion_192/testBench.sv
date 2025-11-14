module testBench();
reg clk;
reg reset;

//reg [0:191] in;


KeyExpansion192
M1(
.clk(clk),
.reset(reset)//,

//.inkey(in)

);
initial begin

clk=0;
reset=1;
#20 reset=0;

//in=128'h000102030405060708090a0b0c0d0e0f1011121314151617;

end
always #15 clk=~clk;
endmodule
