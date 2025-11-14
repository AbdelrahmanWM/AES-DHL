module LastRound(
input clk,
input reset,

input [0:127] start,

input [0:127] key,
output wire [0:127] start_next

);

wire  [0:127] s_box;
wire  [0:127] s_row;
wire   [0:127] m_col;

subBytes128 m1(start,s_box,clk,reset);
shiftrow m2(clk,reset,s_box,s_row);


assign start_next=s_row^key;
endmodule