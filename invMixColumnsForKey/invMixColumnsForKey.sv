module invMixColumnsForKey (
input clk,
input reset,
input reg [0:1407] keyin,

output wire [0:1407] keyout
);

genvar i;
generate
for(i=1;i<10;i++) begin:gen
invMixColumns m1 (clk,reset,keyin[(i*128)+:128],keyout[(i*128)+:128]);
end
endgenerate
assign keyout[0:127]=keyin[0:127];
assign keyout[1280:1407]=keyin[1280:1407];
endmodule
