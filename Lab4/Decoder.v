
`timescale 1ns/1ps

module Decoder(
    input   [7-1:0]     instr_i,
    output              RegWrite,
    output              Branch,
    output              Jump,
    output              WriteBack1,
    output              WriteBack0,
    output              MemRead,
    output              MemWrite,
    output              ALUSrcA,
    output              ALUSrcB,
    output  [2-1:0]     ALUOp
);
reg [10:0] ans;
assign RegWrite = ans[0];
assign Branch = ans[1];
assign Jump = ans[2];
assign WriteBack1 = ans[3];
assign  WriteBack0 = ans[4];
assign MemRead = ans[5];
assign MemWrite = ans[6];
assign ALUSrcA = ans[7];
assign ALUSrcB = ans[8];
assign ALUOp = ans[10:9];
always @(instr_i)begin
    if (instr_i == 'b0110011) begin //R-type
        ans = 'b10000000001;
    end
    else if (instr_i == 'b0010011) begin //addi
        ans = 'b00100000001;
    end
    else if (instr_i == 'b0000011) begin //load
        ans = 'b00100110011;
    end
    else if (instr_i == 'b0100011) begin //store
        ans = 'b00101000000;
    end
    else if (instr_i == 'b1100011) begin //branch
        ans = 'b01000000010;
    end
    else if (instr_i == 'b1101111) begin //jal
        ans = 'b11000001101;
    end
    else if (instr_i == 'b1100111)begin //jalr
        ans = 'b11010001101;
    end
    else begin
        ans = 'b00000000000;
    end
end
/* Write your code HERE */

endmodule

