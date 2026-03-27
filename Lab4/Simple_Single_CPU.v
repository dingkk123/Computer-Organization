`timescale 1ns/1ps
module Simple_Single_CPU(
    input clk_i,
    input rst_i
);

//Internal Signales
//Control Signales
wire RegWrite;
wire Branch;
wire Jump;
wire WriteBack1;
wire WriteBack0;
wire MemRead;
wire MemWrite;
wire ALUSrcA;
wire ALUSrcB;
wire [2-1:0] ALUOp;
wire [3:0] ALU_CTRL;
wire PCSrc;
//ALU Flag
wire Zero;
//Datapath
wire [32-1:0] pc_i;
wire [32-1:0] pc_o;
wire [32-1:0] instr;
wire [32-1:0] RegWriteData;
wire [32-1:0] Imm_Gen_o;
wire [32-1:0] Imm_4 = 4;
wire [4-1:0] ALUControlOut;
wire [4-1:0] ALUControlIn;
assign ALUControlIn[3] = instr[30];
assign ALUControlIn[2:0] = instr[14:12];
assign PCSrc = (Branch & Zero) | Jump;

ProgramCounter PC(
    .clk_i(clk_i),
    .rst_i(rst_i),
    .pc_i(pc_i),
    .pc_o(pc_o)
);
wire [31:0]Adder_sum_o;
Adder Adder_PCPlus4(
    .src1_i(pc_o),
    .src2_i(Imm_4),
    .sum_o(Adder_sum_o)
);

Instr_Memory IM(
    .addr_i(pc_o),
    .instr_o(instr)
);
wire [31:0] read_RSdata_o;
wire [31:0] read_RTdata_o;
Reg_File RF(
    .clk_i(clk_i),
    .rst_i(rst_i),
    .RSaddr_i(instr[19:15]),
    .RTaddr_i(instr[24:20]),
    .RDaddr_i(instr[11:7]),
    .RDdata_i(RegWriteData),
    .RegWrite_i(RegWrite),
    .RSdata_o(read_RSdata_o),
    .RTdata_o(read_RTdata_o)
);


Decoder Decoder(
    .instr_i(instr[6:0]),
    .RegWrite(RegWrite),
    .Branch(Branch),
    .Jump(Jump),
    .WriteBack1(WriteBack1),
    .WriteBack0(WriteBack0),
    .MemRead(MemRead),
    .MemWrite(MemWrite),
    .ALUSrcA(ALUSrcA),
    .ALUSrcB(ALUSrcB),
    .ALUOp(ALUOp)
);

Imm_Gen ImmGen(
    .instr_i(instr),
    .Imm_Gen_o(Imm_Gen_o)
);


ALU_Ctrl ALU_Ctrl(
    .instr(ALUControlIn),
    .ALUOp(ALUOp),
    .ALU_Ctrl_o(ALUControlOut)
);
wire [31:0] M2A_data_o;
MUX_2to1 MUX_ALUSrcA(
    .data0_i(pc_o),
    .data1_i(read_RSdata_o),
    .select_i(ALUSrcA),
    .data_o(M2A_data_o)
);
wire [31:0] PCReg_sum;
Adder Adder_PCReg(
    .src1_i(M2A_data_o),
    .src2_i(Imm_Gen_o),
    .sum_o(PCReg_sum)
);
wire [31:0] M2_PCSrc;
MUX_2to1 MUX_PCSrc(
    .data0_i(Adder_sum_o),
    .data1_i(PCReg_sum),
    .select_i(PCSrc),
    .data_o(pc_i)
);
wire [31:0] M2B_Src;
MUX_2to1 MUX_ALUSrcB(
    .data0_i(read_RTdata_o),
    .data1_i(Imm_Gen_o),
    .select_i(ALUSrcB),
    .data_o(M2B_Src)
);
wire [31:0] alu_result;
alu alu(
    .rst_n(rst_i),
    .src1(read_RSdata_o),
    .src2(M2B_Src),
    .ALU_control(ALUControlOut),
    .zero(Zero),
    .result(alu_result)
);
wire [31:0] Mem_Data;
Data_Memory Data_Memory(
    .clk_i(clk_i),
    .addr_i(alu_result),
    .data_i(read_RTdata_o),
    .MemRead_i(MemRead),
    .MemWrite_i(MemWrite),
    .data_o(Mem_Data)
);
wire [31:0]M2W0;
MUX_2to1 MUX_WriteBack0(
    .data0_i(alu_result),
    .data1_i(Mem_Data),
    .select_i(WriteBack0),
    .data_o(M2W0)
);
wire [31:0]M2W1;
MUX_2to1 MUX_WriteBack1(
    .data0_i(M2W0),
    .data1_i(Adder_sum_o),
    .select_i(WriteBack1),
    .data_o(RegWriteData)
);

endmodule
