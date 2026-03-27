
`timescale 1ns/1ps

module Imm_Gen(
    input  [31:0]instr_i,
    output reg[31:0] Imm_Gen_o
);

//Internal Signals
wire    [7-1:0] opcode;
wire    [2:0]   func3;
wire    [3-1:0] Instr_field;
wire zero;
assign zero = 0;
assign opcode = instr_i[6:0];
assign func3  = instr_i[14:12];

/* Write your code HERE */
always @(instr_i) begin
    if(instr_i[6:0] == 'b0010011) begin 			//addi
        Imm_Gen_o = {{21{instr_i[31]}},instr_i[30:20]};
    end
    else if(instr_i[6:0] == 'b0000011) begin 			//load
        Imm_Gen_o = {{21{instr_i[31]}},instr_i[30:20]};
    end
    else if(instr_i[6:0] == 'b0100011) begin 			//store
        Imm_Gen_o = {{21{instr_i[31]}},instr_i[30:25],instr_i[11:8],instr_i[7]};
    end
    else if(instr_i[6:0] == 'b1100011) begin 			//branch
        Imm_Gen_o = {{20{instr_i[31]}},{2{instr_i[7]}},instr_i[30:25],instr_i[11:8]};
    end
    else if(instr_i[6:0] == 'b1101111) begin 			//jal
        Imm_Gen_o = {{12{instr_i[31]}},instr_i[19:12],{2{instr_i[20]}},instr_i[30:25],instr_i[24:21]};
    end
    else if(instr_i[6:0] == 'b1100111)begin 			//jalr
        Imm_Gen_o = {{21{instr_i[31]}},instr_i[30:20]};
    end
end
endmodule
