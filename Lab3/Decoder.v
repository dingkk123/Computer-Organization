`timescale 1ns/1ps

module Decoder(
	input	[32-1:0] 	instr_i,
	output wire			ALUSrc,
	output wire			RegWrite,
	output wire			Branch,
	output wire [2-1:0]	ALUOp
	);
	
//Internal Signals
wire	[7-1:0]		opcode;
wire 	[3-1:0]		funct3;
wire	[3-1:0]		Instr_field;//lab2 unuse
wire	[9-1:0]		Ctrl_o;//lab2 unuse

reg src,rw,br,op;

assign opcode = instr_i[6:0];
assign funct3 = instr_i[14:12];
/* Write your code HERE */
//the below are the Rtype signal
assign ALUSrc = 1'b0;
assign RegWrite = 1'b1;
assign Branch = 1'b0;
assign ALUOp = 2'b10;


endmodule





                    
                    
