
`timescale 1ns/1ps
/*instr[30,14:12]*/
module ALU_Ctrl(
    input       [4-1:0] instr,
    input       [2-1:0] ALUOp,
    output      [4-1:0] ALU_Ctrl_o
);
wire [2:0] func3;
reg  [3:0] ans;
assign func3 = instr[2:0];
assign  ALU_Ctrl_o = ans;
/* Write your code HERE */
always @(instr,ALUOp)begin
    if (ALUOp == 2) begin //R-type
       		if(instr == 0) begin //add
			ans = 2;
		end
		else if (instr == 8)begin //sub
			ans = 6;
		end
		else if (instr == 7)begin //and
			ans= 0;
		end
		else if (instr == 6)begin //or
			ans = 1;
		end
		else if (instr == 4)begin //xor
			ans = 3;
		end
		else if (instr == 2)begin //slt
			ans = 7;
		end
		else if (instr == 1)begin //sll
			ans = 4;
		end
		else if (instr == 13)begin //sra
			ans = 5;
		end
    end
    else if (ALUOp == 0)begin //load,store
        ans = 2;
    end
    else if (ALUOp == 1) begin //beq
        ans = 6;
    end
end
endmodule

