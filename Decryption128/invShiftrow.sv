module invShiftrow ( clk,reset,in,out);
input clk;
input reset;

input [0:127]in;
output [0:127] out;
reg [0:127] temp;

always @(posedge clk) begin

temp[0:7]=in[0:7]; //1
temp[8:15]=in[104:111];//2
temp[16:23]=in[80:87];//3
temp[24:31]=in[56:63];//4
temp[32:39]=in[32:39];//5
temp[40:47]=in[8:15];//6
temp[48:55]=in[112:119];//7
temp[56:63]=in[88:95];//8
temp[64:71]=in[64:71];//9
temp[72:79]=in[40:47];//10
temp[80:87]=in[16:23];//11
temp[88:95]=in[120:127];//12
temp[96:103]=in[96:103];//13
temp[104:111]=in[72:79];//14
temp[112:119]=in[48:55];//15
temp[120:127]=in[24:31];//16
end
assign  out=temp;




endmodule