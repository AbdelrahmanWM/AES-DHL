module testbench;
reg clk;
reg reset;
reg [127:0] word;
wire  [127:0] outword;
subBytes128(.clk(clk),.reset(reset),.invector(word),.outvector(outword));
always #20 clk=~clk;
initial begin
word =128'hAABBCCDDAABBCCDDAABBCCDDAABBCCDD;
reset=0;
clk=0;
end
endmodule