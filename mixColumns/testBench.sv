module testBench();
reg [0:127] in;
wire [0:127] out;
reg reset, clk;
initial
begin
clk=0;
#5 in =128'ha7be1a6997ad739bd8c9ca451f618b61;
#15 clk=1;

end

 mixColumns wee (in,out,clk,reset);
 
endmodule