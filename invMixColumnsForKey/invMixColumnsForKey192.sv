module invMixColumnsForKey192 (
input clk,
input reset,

input reg [0:1663] keyin,

output wire [0:1663] keyout
);
genvar i;
generate
for(i=1;i<12;i++) begin:gen
invMixColumns m1 (clk,reset,keyin[(i*128)+:128],keyout[(i*128)+:128]);
end
endgenerate
assign keyout[0:127]=keyin[0:127];
assign keyout[1536:1663]=keyin[1536:1663];
endmodule
