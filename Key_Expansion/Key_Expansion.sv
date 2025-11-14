module Key_Expansion(clk,reset,in,out);
input [0:127] in;
output [0:127] out;
int i;
reg [0:255] in2;
wire [0:255] out2;
input clk;
input reset; 
always @(posedge clk)begin
if(reset)
i=0;
else begin
if(i<2)begin
in2[(i*128)+:127]=in;
i=i+1;
end
end
end
KeyExpansion key1 (.clk(clk),.reset(reset),.inkey(in2),.outkey(out2));

endmodule