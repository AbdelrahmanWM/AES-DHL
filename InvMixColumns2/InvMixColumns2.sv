module InvMixColumns2(
//input mixed;
output reg [0:127]unmixed
);
reg [0:127] c_matrix;
reg [0:127] mixed;
reg [0:31] temp;		//storage before xor
reg [0:31] temp1;
reg [0:31] temp2;
reg [0:31] temp3;
reg [0:31] temp4;
integer i,j,k,o,t,v,def,un;		//i between row of cmatrix -- j loops of powers -- k loops for forming unmixed 1 row -- o for forming unmixed -- t,v explained
initial
begin
c_matrix=128'h0e0b0d09090e0b0d0d090e0b0b0d090e;//const.
// mixed=128'h046681e5e0cb199a48f8d37a2806264c;
   mixed=128'hbd6e7c3df2b5779e0b61216e8b10b689;
//mixed=128'hbd6e7c3df2b5779e0b61216e8b10b689;
 t=0;
 un=0;
//end
//always @(*)
//begin
	for(o=0;o<4;o=o+1)
	begin
		v=0;			//mixed shift words
		for(k=0;k<4;k=k+1)
		begin
			for( i=0;i<32;i=i+1)
			begin
			def=0;
				if(i==4 || i==12 || i==20 || i==28)
				begin
					case(c_matrix[i+t +: 4])
					4'he:begin
						temp1[i-4 +:8]=mixed[i+v-4 +:8];
							for(j=0;j<3;j=j+1)
								begin
								if(temp1[i-4 +:4]>= 4'h8)
									temp1[i-4 +:8]=(temp1[i-4 +:8]<<1) ^ 8'h1b;
								else
									temp1[i-4 +:8]=(temp1[i-4 +:8]<<1);
								end
								temp2[i-4+:8]=mixed[i+v-4 +:8];
							for(j=0;j<2;j=j+1)
								begin
								if(temp2[i-4+:4]>=4'h8)
									temp2[i-4+:8]=(temp2[i-4+:8]<<1)^ 8'h1b;
								else
									temp2[i-4+:8]=(temp2[i-4+:8]<<1);
								end
							if(mixed[i+v-4 +:4]>= 4'h8)
									temp[i-4+:8]=((mixed[i+v-4 +:8]<<1) ^ 8'h1b )^temp1[i-4+:8]^temp2[i-4+:8];
							else
									temp[i-4+:8]=(mixed[i+v-4 +:8]<<1)^temp1[i-4+:8]^temp2[i-4+:8];
						end
					4'hb:begin
						temp1[i-4+:8]=mixed[i+v-4+:8];
							for(j=0;j<3;j=j+1)
								begin
								if(temp1[i-4 +:4]>= 4'h8)
									temp1[i-4 +:8]=(temp1[i-4 +:8]<<1) ^ 8'h1b;
								else
									temp1[i-4 +:8]=(temp1[i-4 +:8]<<1);
								end
							if(mixed[i+v-4+:4]>= 4'h8)
									temp[i-4+:8]=((mixed[i+v-4+:8]<<1) ^ 8'h1b )^temp1[i-4+:8]^mixed[i+v-4+:8];
							else
									temp[i-4+:8]=(mixed[i+v-4+:8]<<1)^temp1[i-4+:8]^mixed[i+v-4+:8];
						end
					4'hd:begin
						temp1[i-4+:8]=mixed[i+v-4+:8];
							for(j=0;j<3;j=j+1)
 begin
								if(temp1[i-4 +:4]>= 4'h8)
									temp1[i-4 +:8]=(temp1[i-4 +:8]<<1) ^ 8'h1b;
								else
									temp1[i-4 +:8]=(temp1[i-4 +:8]<<1);
								end
							temp2[i-4+:8]=mixed[i+v-4 +:4];
							for(j=0;j<2;j=j+1)
								begin
								if(temp2[i-4+:4]>=4'h8)
									temp2[i-4+:8]=(temp2[i-4+:8]<<1)^ 8'h1b;
								else
									temp2[i-4+:8]=(temp2[i-4+:8]<<1);
								end
							temp[i-4+:8]=temp1[i-4+:8]^mixed[i+v-4+:8]^temp2[i-4+:8];
						end
					4'h9:begin											//done
							temp1[i-4+:8]=mixed[i+v-4+:8];
							for(j=0;j<3;j=j+1)
								begin
								if(temp1[i-4 +:4]>= 4'h8)
									temp1[i-4 +:8]=(temp1[i-4 +:8]<<1) ^ 8'h1b;
								else
									temp1[i-4 +:8]=(temp1[i-4 +:8]<<1);
								end
							temp[i-4+:8]=temp1[i-4+:8]^mixed[i+v-4 +:8];
							end
					default:
						def=def+1;	
					endcase
				end
			end
	unmixed[un +:8]	={{{temp[0:7]^temp[8:15]}^temp[16:23]}^temp[24:31]};
	un=un+8;
	v=v+32;		//
	end

t=t+32;		//cmatrix shift rows
end
end

endmodule