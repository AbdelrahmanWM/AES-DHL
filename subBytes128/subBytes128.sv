



module subBytes128(invector,outvector,clk,reset);
input clk;
input reset;
input [0:127] invector;
output [0:127] outvector;
reg [0:127] outvector_reg;
wire [0:31] word1,word2,word3,word4;
subBytes m1(.clk(clk),.reset(reset),.word(invector[0:31]),.outword(word1));
subBytes m2(.clk(clk),.reset(reset),.word(invector[32:63]),.outword(word2));
subBytes m3(.clk(clk),.reset(reset),.word(invector[64:95]),.outword(word3));
subBytes m4(.clk(clk),.reset(reset),.word(invector[96:127]),.outword(word4));
always @ (posedge clk)
begin
outvector_reg<={word1,word2,word3,word4};
end
assign outvector=outvector_reg;
endmodule

