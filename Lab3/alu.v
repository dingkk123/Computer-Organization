`timescale 1ns/1ps

module alu(
	input                   rst_n,         // negative reset            (input)
	input	     [32-1:0]	src1,          // 32 bits source 1          (input)
	input	     [32-1:0]	src2,          // 32 bits source 2          (input)
	input 	     [ 4-1:0] 	ALU_control,   // 4 bits ALU control input  (input)
	output reg   [32-1:0]	result,        // 32 bits result            (output)
	output reg              zero,          // 1 bit when the output is 0, zero must be set (output)
	output reg              cout,          // 1 bit carry out           (output)
	output reg              overflow       // 1 bit overflow            (output)
	);

/* Write your code HERE */

wire [31:0]res;
wire zer ,out ,over;

reg [1:0] op;

wire[31:0] carry;
reg ain ,bin ,less;

wire set;
//the carryin[0] of the sub and slt need to be 1
assign carry[0] = (ALU_control == 4'b0110) ? 1 : (ALU_control == 4'b0111) ? 1 : 0;
assign set = src1[31] ^ ~src2[31] ^ carry[31];//calaulate the set		  



always @ (*)
begin
	if(rst_n == 1)
	begin
		less <= 1'b0;
	
		case(ALU_control)
			4'b0000 :       //and
				begin
					ain <= 0;
					bin <= 0;
					op <= 2'b00;
				end
			4'b0001 :       //or
				begin
					ain <= 0;
					bin <= 0;
					op <= 2'b01;
				end
			4'b0010 :	//add
				begin
					ain <= 0;
					bin <= 0;
					op <= 2'b10;
				end
			4'b0110 :	//sub
				begin
					ain <= 0;
					bin <= 1;
					op <= 2'b10;
				end
			4'b1100 :	//a nor b = a' & b'
				begin
					ain <= 1;
					bin <= 1;
					op <= 2'b00;
				end
			4'b1101	:	//a nand b = a' or b' 
				begin
					ain <= 1;
					bin <= 1;
					op <= 2'b01;
				end
			4'b0111 :	//slt = 1 when a < b
				begin
					ain <= 0;
					bin <= 1;
					op <= 2'b11;
				end
			4'b1010 :	//xor
				begin   //下面三個先給and的訊號讓他跑下面的迴圈

					ain <= 0;
					bin <= 0;
					op <= 2'b00;
				end	
			4'b1000 :	//sll
				begin	//下面三個先給and的訊號讓他跑下面的迴圈
					ain <= 0;
					bin <= 0;
					op <= 2'b00;
				end
			4'b1001 :	//sra
				begin	//下面三個先給and的訊號讓他跑下面的迴圈
					ain <= 0;
					bin <= 0;
					op <= 2'b00;	
				end
			default : ;
		endcase
	end
end

//connect the set to the 1st alu's less
	
alu_1bit alu0( src1[0] ,src2[0] ,set ,ain ,bin ,carry[0] ,op ,res[0] ,carry[1]);

genvar i;
generate
	for(i=1;i<31;i=i+1)
	begin
		alu_1bit alu( src1[i] ,src2[i] ,less ,ain ,bin ,carry[i] ,op ,res[i] ,carry[i+1]);
	end
endgenerate

alu_1bit alu31( src1[31] ,src2[31] ,less ,ain ,bin ,carry[31] ,op ,res[31] ,out);
		

wire tmp1,tmp2;
assign tmp1 = ain ? ~src1[31] : src1[31];//tmp1 and tmp2 are used to calculate the overflow
assign tmp2 = bin ? ~src2[31] : src2[31];
reg [31:0]tempres;
reg rest;
always @(*)
begin
	if(ALU_control == 4'b0111)
	begin
		cout <= 1'b0;
		overflow <= 1'b0;
	end
	else
	begin
		overflow <= ~(tmp1 ^ tmp2) & (tmp1 ^ result[31]);
		cout <= out;
	end
	
	if(ALU_control == 4'b1010)//xor
	begin
		result <= src1 ^ src2;
	end
	else if(ALU_control == 4'b1000)//sll
	begin
		result <= src1 << src2;
	end
	else if(ALU_control == 4'b1001)//sra
	begin
		if(src1[31] == 1'b1)// the negative number way
		begin
			result <= ($signed(src1) >>> $signed(src2));
		end
		else
			result <= src1 >>> src2;
			
	end
	else	//lab2的result
		result <= res;


	zero <= ~(|result);//calculate zero
	
end

endmodule
