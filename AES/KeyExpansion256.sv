module KeyExpansion256(
input clk,
input reset,
input [0:255] inkey,

output wire [0:1919] outkey
);

reg [0:2047] outreg;

genvar i;

//always @(posedge clk)
//$monitor(" ",outkey[1442:1633]);
assign outreg[0:255]=inkey;//inkey;
generate
for(i=1;i<8;i++)begin:gen


KeyExpansion_256 m2 (outreg[((i-1)*256)+:256],outreg[(i*256)+:256 ],clk,reset,i);

end

assign outkey=outreg[0:1919];


endgenerate
endmodule

