

module invMixColumns(
    input wire clk,
    input wire reset,
    input wire [0:127] state_imc_in,
    output wire [0:127] state_imc_out
	);
	
		
	//Internal logic
	reg [0:127] temp; 
	reg [0:127] state_imc_out_reg; 
	reg [0:127] state_imc_out_next;
	
	wire [0:127] mul_14_out;
	reg [0:127] mul_14_reg;
	
	wire [0:127] mul_13_out;
	reg [0:127] mul_13_reg;
	
	wire [0:127] mul_11_out;
	reg [0:127] mul_11_reg;
	
	wire [0:127] mul_9_out;
	reg [0:127] mul_9_reg;
	
	
	always @(posedge clk)
    begin
        state_imc_out_reg <= state_imc_out_next;
		mul_14_reg <= mul_14_out;
    	mul_13_reg <= mul_13_out;
    	mul_11_reg <= mul_11_out;
    	mul_9_reg <= mul_9_out;
    end
	
	always @*
    begin
//    	//Combinational logic
    	state_imc_out_next = state_imc_in;
    	
        temp[0:7] =  (mul_14_reg[0:7]) ^ (mul_11_reg[8:15]) ^ (mul_13_reg[16:23]) ^ (mul_9_reg[24:31]);
        temp[8:15] = (mul_9_reg[0:7]) ^ (mul_14_reg[8:15]) ^ (mul_11_reg[16:23]) ^ (mul_13_reg[24:31]);
        temp[16:23] = (mul_13_reg[0:7]) ^ (mul_9_reg[8:15]) ^ (mul_14_reg[16:23]) ^ (mul_11_reg[24:31]);
        temp[24:31] = (mul_11_reg[0:7]) ^ (mul_13_reg[8:15]) ^ (mul_9_reg[16:23]) ^ (mul_14_reg[24:31]);
    
        temp[32:39] = (mul_14_reg[32:39]) ^ (mul_11_reg[40:47]) ^ (mul_13_reg[48:55]) ^ (mul_9_reg[56:63]);
		  temp[40:47] = (mul_9_reg[32:39]) ^ (mul_14_reg[40:47]) ^ (mul_11_reg[48:55]) ^ (mul_13_reg[56:63]);
		  temp[48:55] = (mul_13_reg[32:39]) ^ (mul_9_reg[40:47]) ^ (mul_14_reg[48:55]) ^ (mul_11_reg[56:63]);
		  temp[56:63] = (mul_11_reg[32:39]) ^ (mul_13_reg[40:47]) ^ (mul_9_reg[48:55]) ^ (mul_14_reg[56:63]);
		  
    
        temp[64:71] = (mul_14_reg[64:71]) ^ (mul_11_reg[72:79]) ^ (mul_13_reg[80:87]) ^ (mul_9_reg[88:95]);
		   temp[72:79] = (mul_9_reg[64:71]) ^ (mul_14_reg[72:79]) ^ (mul_11_reg[80:87]) ^ (mul_13_reg[88:95]);
			 temp[80:87] = (mul_13_reg[64:71]) ^ (mul_9_reg[72:79]) ^ (mul_14_reg[80:87]) ^ (mul_11_reg[88:95]);
			  temp[88:95] = (mul_11_reg[64:71]) ^ (mul_13_reg[72:79]) ^ (mul_9_reg[80:87]) ^ (mul_14_reg[88:95]);
		  
        
        temp[96:103] = (mul_14_reg[96:103]) ^ (mul_11_reg[104:111]) ^ (mul_13_reg[112:119]) ^ (mul_9_reg[120:127]);
		  temp[104:111] = (mul_9_reg[96:103]) ^ (mul_14_reg[104:111]) ^ (mul_11_reg[112:119]) ^ (mul_13_reg[120:127]);
		  temp[112:119] = (mul_13_reg[96:103]) ^ (mul_9_reg[104:111]) ^ (mul_14_reg[112:119]) ^ (mul_11_reg[120:127]);
		  temp[120:127] = (mul_11_reg[96:103]) ^ (mul_13_reg[104:111]) ^ (mul_9_reg[112:119]) ^ (mul_14_reg[120:127]);
		  
       
        
        
        state_imc_out_next[0:127] = temp[0:127];


    end
    
    assign state_imc_out = state_imc_out_next;
    
    mul_by_14 i_mul_14(
	    . mul_14_in(state_imc_in),
	    . mul_14_out(mul_14_out));
    
    mul_by_13 i_mul_13(
	    . mul_13_in(state_imc_in),
	    . mul_13_out(mul_13_out));
    
    mul_by_11 i_mul_11(
	    . mul_11_in(state_imc_in),
	    . mul_11_out(mul_11_out));
    
    mul_by_9 i_mul_9(
	    . mul_9_in(state_imc_in),
	    . mul_9_out(mul_9_out));
		

     
    
endmodule