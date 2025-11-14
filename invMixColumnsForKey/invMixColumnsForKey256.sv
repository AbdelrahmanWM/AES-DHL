module invMixColumnsForKey256 (
input clk,
input reset,
input reg [0:1919] keyin,

output wire [0:1919] keyout
);

genvar i;
generate
for(i=1;i<14;i++) begin:gen
invMixColumns m1 (clk,reset,keyin[(i*128)+:128],keyout[(i*128)+:128]);
end
endgenerate
assign keyout[0:127]=keyin[0:127];
assign keyout[1792:1919]=keyin[1792:1919];
endmodule
