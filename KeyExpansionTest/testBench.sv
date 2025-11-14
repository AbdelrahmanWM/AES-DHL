module testBench();
reg [0:7] in;
wire out2;

reg clk;
reg reset;
KeyExpansionTest m4 (.clk(clk),.reset(reset),.in(in),.out2(out2));
initial begin
clk=0;
reset=0;
 reset=1;
in=8'h00;

#29 in=8'h01;
#30 in=8'h02;
#30 in=8'h03;
#30 in=8'h04;
#30 in=8'h05;
#30 in=8'h06;
#30 in=8'h07;
#30 in=8'h08;
#30 in=8'h09;
#30 in=8'h0a;
#30 in=8'h0b;
#30 in=8'h0c;
#30 in=8'h0d;
#30 in=8'h0e;
#30 in=8'h0f;
#30 in=8'h10;
#30 in=8'h11;
#30 in=8'h12;
#30 in=8'h13;
#30 in=8'h14;
#30 in=8'h15;
#30 in=8'h16;
#30 in=8'h17;
#30 in=8'h18;
#30 in=8'h19;
#30 in=8'h1a;
#30 in=8'h1b;
#30 in=8'h1c;
#30 in=8'h1d;
#30 in=8'h1e;
#30 in=8'h1f;



end 
always #15 clk=~clk;
endmodule