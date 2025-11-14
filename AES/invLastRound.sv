module invLastRound (
input clk,
input reset,

input [0:127] start,

input [0:127] key,
output wire [0:127] start_next

);

wire  [0:127] is_box;
wire  [0:127] is_row;


invSubBytes128 m1(start,is_box,clk,reset);
invShiftrow m2(clk,reset,is_box,is_row);


assign start_next=is_row^key;
endmodule