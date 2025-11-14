module KeyExpansion192 
(input clk,
input reset,
input [0:191] inkey,

output wire [0:1663] outkey
);

reg [0:1727] outreg;
wire [0:191] reg1;
genvar i;

//always @(posedge clk)
//$monitor(" ",outkey[1442:1633]);
assign outreg[0:191]=inkey;//inkey;
generate
for(i=1;i<9;i++)begin:gen


KeyExpansion_192 m2 (outreg[((i-1)*192)+:192],outreg[(i*192)+:192 ],clk,reset,i);

end

assign outkey=outreg[0:1663];


endgenerate
endmodule


