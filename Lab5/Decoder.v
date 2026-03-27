`timescale 1ns/1ps

module Decoder(
    input [32-1:0]  instr_i,
    output reg         Branch,
    output reg         ALUSrc,
    output reg         RegWrite,
    output reg [2-1:0] ALUOp,
    output reg         MemRead,
    output reg         MemWrite,
    output reg         MemtoReg,
    output reg         Jump
);

//Internal Signals
wire    [7-1:0]     opcode;
wire    [3-1:0]     funct3;
wire    [3-1:0]     Instr_field;
wire    [9:0]       Ctrl_o;
reg [10:0] ans;
/* Write your code HERE */
assign opcode = instr_i[6:0];
assign funct3 = instr_i[14:12];
always @(instr_i) begin
    if (instr_i[6:0]== 'b0110011) begin //R-type
        ans = 'b10000000001;
    end
    else if (instr_i[6:0]== 'b0010011) begin //addi
        ans = 'b10100000001;
    end
    else if (instr_i[6:0]== 'b0000011) begin //load
        ans = 'b00100110001;
    end
    else if (instr_i[6:0]== 'b0100011) begin //store
        ans = 'b00101000000;
    end
    else if (instr_i[6:0]== 'b1100011) begin //branch
        ans = 'b01000000010;
    end
    else if (instr_i[6:0]== 'b1101111) begin //jal
        ans = 'b11000001101;
    end
    else if (instr_i[6:0]== 'b1100111)begin //jalr
        ans = 'b11010001101;
    end
    else begin
        ans = 'b00000000000;
    end
    RegWrite = ans[0];
    Branch = ans[1];
    Jump = ans[2];
    MemRead = ans[5];
    MemtoReg = ans[4];
    MemWrite = ans[6];
    ALUSrc = ans[8];
    ALUOp = ans[10:9];
end
endmodule







