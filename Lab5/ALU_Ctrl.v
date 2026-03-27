`timescale 1ns/1ps

module ALU_Ctrl(
    input       [4-1:0] instr,
    input       [2-1:0] ALUOp,
    output reg  [4-1:0] ALU_Ctrl_o
);
wire [2:0] func3;
assign func3 = instr[2:0];
/* Write your code HERE */
always @(instr,ALUOp)begin
    if (ALUOp == 2) begin //R-type
       		if(instr == 0) begin //add
			ALU_Ctrl_o = 2;
		end
		else if (instr == 8)begin //sub
			ALU_Ctrl_o = 6;
		end
		else if (instr == 7)begin //and
			ALU_Ctrl_o= 0;
		end
		else if (instr == 6)begin //or
			ALU_Ctrl_o = 1;
		end
		else if (instr == 4)begin //xor
			ALU_Ctrl_o = 3;
		end
		else if (instr == 2)begin //slt
			ALU_Ctrl_o = 7;
		end
		else if (instr == 1)begin //sll
			ALU_Ctrl_o = 4;
		end
		else if (instr == 13)begin //sra
			ALU_Ctrl_o = 5;
		end
    end
    else if (ALUOp == 0)begin //load,store
        ALU_Ctrl_o = 2;
    end
    else if (ALUOp == 1) begin //beq
        ALU_Ctrl_o = 6;
    end
end
endmodule
