module KeyExpansion128 
(input clk,
input reset,
input [0:127] inkey,
 output reg [0:1407] outkey




);
genvar i;

//always @(posedge clk)

assign outkey[0:127]=inkey;
generate
for(i=1;i<11;i++)begin:gen


KeyExpansion m1 (outkey[((i-1)*128)+:128],outkey[(i*128)+:128 ],clk,reset,i);
end
endgenerate
endmodule


