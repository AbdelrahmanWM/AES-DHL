module testBench();
reg [0:63] key;
reg [0:63] text;
wire [0:127] out;
reg clk;

reg reset;
test MM (key,text,out,clk,reset);
initial begin 
reset=1;

clk=0;
#31 reset=0;
    key =64'h0001020304050607;
    text=64'h0011223344556677;
#30  key=64'h08090a0b0c0d0e0f;
 text=64'h8899aabbccddeeff;
    
#30

key=64'h1011121314151617;
#30

key=64'h18191a1b1c1d1e1f;
end
always #15 clk=~clk;
endmodule