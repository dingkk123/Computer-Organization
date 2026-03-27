`timescale 1ns/1ps
module ForwardingUnit (
    input [5-1:0] IDEXE_RS1,
    input [5-1:0] IDEXE_RS2,
    input [5-1:0] EXEMEM_RD,
    input [5-1:0] MEMWB_RD,
    input EXEMEM_RegWrite,
    input MEMWB_RegWrite,
    output reg [2-1:0] ForwardA,
    output reg [2-1:0] ForwardB
);
/* Write your code HERE */
always@(IDEXE_RS1,IDEXE_RS2,EXEMEM_RD,MEMWB_RD,EXEMEM_RegWrite,MEMWB_RegWrite) begin
    if((IDEXE_RS1 == EXEMEM_RD) && (EXEMEM_RD!=0) && (EXEMEM_RegWrite)) begin
        ForwardA = 'b10;
    end
    else if( (MEMWB_RD) && (MEMWB_RD!=0) && (MEMWB_RD ==IDEXE_RS1)) begin
        ForwardA = 'b01;
    end
    else begin
        ForwardA = 'b00;
    end

    if((IDEXE_RS2 == EXEMEM_RD) && (EXEMEM_RD!=0) && (EXEMEM_RegWrite)) begin
        ForwardB = 'b10;
    end
    else if( (MEMWB_RD) && (MEMWB_RD!=0) && (MEMWB_RD ==IDEXE_RS2)) begin
        ForwardB = 'b01;
    end
    else begin
        ForwardB= 'b00;
    end
end
endmodule

