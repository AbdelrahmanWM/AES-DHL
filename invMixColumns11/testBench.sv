module testBench();
reg clk;
reg reset;
reg [0:127]mixed;
wire [0:127]out;
invMixColumns11 M1 (mixed,out);
initial begin
clk=0;
reset=1;

#30 reset=0;


mixed=128'hbd6e7c3df2b5779e0b61216e8b10b689;
end

always #15 clk=~clk;
endmodule
