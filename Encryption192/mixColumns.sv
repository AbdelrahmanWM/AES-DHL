module mixColumns(a,out,clk,reset);
input clk;
input reset;
input [0:127] a;
output [0:127] out;



assign out[0:7]= mixcolumn_func (a[0:7],a[8:15],a[16:23],a[24:31]);
assign out[8:15]= mixcolumn_func (a[8:15],a[16:23],a[24:31],a[0:7]);
assign out[16:23]= mixcolumn_func (a[16:23],a[24:31],a[0:7],a[8:15]);
assign out[24:31]= mixcolumn_func (a[24:31],a[0:7],a[8:15],a[16:23]);

assign out[32:39]= mixcolumn_func (a[32:39],a[40:47],a[48:55],a[56:63]);
assign out[40:47]= mixcolumn_func (a[40:47],a[48:55],a[56:63],a[32:39]);
assign out[48:55]= mixcolumn_func (a[48:55],a[56:63],a[32:39],a[40:47]);
assign out[56:63]= mixcolumn_func (a[56:63],a[32:39],a[40:47],a[48:55]);

assign out[64:71]= mixcolumn_func (a[64:71],a[72:79],a[80:87],a[88:95]);
assign out[72:79]= mixcolumn_func (a[72:79],a[80:87],a[88:95],a[64:71]);
assign out[80:87]= mixcolumn_func (a[80:87],a[88:95],a[64:71],a[72:79]);
assign out[88:95]= mixcolumn_func (a[88:95],a[64:71],a[72:79],a[80:87]);

assign out[96:103]= mixcolumn_func (a[96:103],a[104:111],a[112:119],a[120:127]);
assign out[104:111]= mixcolumn_func (a[104:111],a[112:119],a[120:127],a[96:103]);
assign out[112:119]= mixcolumn_func (a[112:119],a[120:127],a[96:103],a[104:111]);
assign out[120:127]= mixcolumn_func (a[120:127],a[96:103],a[104:111],a[112:119]);


function [7:0] mixcolumn_func;
input [7:0] i1,i2,i3,i4;
begin
mixcolumn_func[7]=i1[6] ^ i2[6] ^ i2[7] ^ i3[7] ^ i4[7];
mixcolumn_func[6]=i1[5] ^ i2[5] ^ i2[6] ^ i3[6] ^ i4[6];
mixcolumn_func[5]=i1[4] ^ i2[4] ^ i2[5] ^ i3[5] ^ i4[5];
mixcolumn_func[4]=i1[3] ^ i1[7] ^ i2[3] ^ i2[4] ^ i2[7] ^ i3[4] ^ i4[4];
mixcolumn_func[3]=i1[2] ^ i1[7] ^ i2[2] ^ i2[3] ^ i2[7] ^ i3[3] ^ i4[3];
mixcolumn_func[2]=i1[1] ^ i2[1] ^ i2[2] ^ i3[2] ^ i4[2];
mixcolumn_func[1]=i1[0] ^ i1[7] ^ i2[0] ^ i2[1] ^ i2[7] ^ i3[1] ^ i4[1];
mixcolumn_func[0]=i1[7] ^ i2[7] ^ i2[0] ^ i3[0] ^ i4[0];
end
endfunction
endmodule