
module wrapper (
input clk,
input reset,
input enable,
output wire [0:2]led

);
wire [0:255] key;

reg [0:127] text;
wire [0:127] stext1;
wire [0:127] stext2;
wire [0:127] stext3;

wire [0:127] outtext1;
wire [0:127] outtext2;
wire [0:127] outtext3;
always @ (posedge clk)begin
if(reset)
begin
text=128'hX;


end
else 
begin 
if(enable)begin
text=128'h00112233445566778899aabbccddeeff;


end
end
end
assign key=(!reset)?256'h000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f:256'hX;
//if(stext1==128'h69c4e0d86a7b0430d8cdb78070b4c55a)
//led[0]=1;
//if(stext2==128'hdda97ca4864cdfe06eaf70a0ec0d7191)
//led[1]=1;
//if(stext3==128'h8ea2b7ca516745bfeafc49904b496089)
//led[2]=1;
/*
always @(posedge clk)begin
if(!reset)begin
if(outtext1==128'h00112233445566778899aabbccddeeff)
led[0]=1;
else
led[0]=0;
if(outtext2==128'h00112233445566778899aabbccddeeff)
led[1]=1;
else
led[1]=0;
if(outtext3==128'h00112233445566778899aabbccddeeff)
led[2]=1;
else 
led[2]=0;
end
end*/
assign led[0]=(outtext1==128'h00112233445566778899aabbccddeeff)?1:0;
assign led[1]=(outtext2==128'h00112233445566778899aabbccddeeff)?1:0;
assign led[2]=(outtext3==128'h00112233445566778899aabbccddeeff)?1:0;
localparam N1=4;
localparam N2=6;
localparam N3=8;

AES  #(N1) M1 (clk,reset,text,key[0:127],stext1,outtext1);
AES  #(N2) M2 (clk,reset,text,key[0:191],stext2,outtext2);
AES  #(N3) M3 (clk,reset,text,key,stext3,outtext3);
endmodule

