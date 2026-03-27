`timescale 1ns/1ps

module ALU_Ctrl(
	input		[4-1:0]	instr,
	input		[2-1:0]	ALUOp,
	output	reg [4-1:0] ALU_Ctrl_o
	);
	
/* Write your code HERE */
always @(*)
begin
		case(instr)
			4'b0000:	//add
				begin
				    ALU_Ctrl_o <= 4'b0010;
				end
			4'b1000:	//sub
				begin
				    ALU_Ctrl_o <= 4'b0110;
				end
			4'b0111:	//and
				begin
				    ALU_Ctrl_o <= 4'b0000;
				end
			4'b0110:	//or
				begin
				    ALU_Ctrl_o <= 4'b0001;
				end
			4'b0010:	//slt
				begin
				    ALU_Ctrl_o <= 4'b0111;
				end
		
			4'b0100:	//define the ctrlop of xor is
				begin	//1010
				    ALU_Ctrl_o <= 4'b1010;
				end
			4'b0001:	//define the ctrlop of sll is
				begin	//1000
				    ALU_Ctrl_o <= 4'b1000;
				end
			4'b1101:	//define the ctrlop of sra is
				begin	//1001
				    ALU_Ctrl_o <= 4'b1001;
				end
		endcase
end

endmodule
