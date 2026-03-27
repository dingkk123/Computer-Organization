`timescale 1ns/1ps

module alu(
    input                   rst_n,         // negative reset            (input)
    input        [32-1:0]   src1,          // 32 bits source 1          (input)
    input        [32-1:0]   src2,          // 32 bits source 2          (input)
    input        [ 4-1:0]   ALU_control,   // 4 bits ALU control input  (input)
    output reg   [32-1:0]   result,        // 32 bits result            (output)
    output reg              zero,           // 1 bit when the output is 0, zero must be set (output)
	output reg              cout,          // 1 bit carry out           (output)
	output reg              overflow       // 1 bit overflow            (output)
);
wire r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13,r14,r15,r16,r17,r18,r19,r20,r21,r22,r23,r24,r25,r26,r27,r28,r29,r30,r31;
	wire c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31;
	reg signed [31:0] s_src1;
	reg signed [31:0] s_src2;
	reg zero_set;
	reg temp;
	reg set;
	wire w_z,plus;
	assign plus = (ALU_control == 'd6);
	assign w_z = 0;
	alu_1bit a1(src1[0],src2[0],set,ALU_control[3],ALU_control[2],plus,ALU_control[1:0],r0,c0);
	alu_1bit a2(src1[1],src2[1],w_z,ALU_control[3],ALU_control[2],c0,ALU_control[1:0],r1,c1);
	alu_1bit a3(src1[2],src2[2],w_z,ALU_control[3],ALU_control[2],c1,ALU_control[1:0],r2,c2);
	alu_1bit a4(src1[3],src2[3],w_z,ALU_control[3],ALU_control[2],c2,ALU_control[1:0],r3,c3);
	alu_1bit a5(src1[4],src2[4],w_z,ALU_control[3],ALU_control[2],c3,ALU_control[1:0],r4,c4);
	alu_1bit a6(src1[5],src2[5],w_z,ALU_control[3],ALU_control[2],c4,ALU_control[1:0],r5,c5);
	alu_1bit a7(src1[6],src2[6],w_z,ALU_control[3],ALU_control[2],c5,ALU_control[1:0],r6,c6);
	alu_1bit a8(src1[7],src2[7],w_z,ALU_control[3],ALU_control[2],c6,ALU_control[1:0],r7,c7);
	alu_1bit a9(src1[8],src2[8],w_z,ALU_control[3],ALU_control[2],c7,ALU_control[1:0],r8,c8);
	alu_1bit a10(src1[9],src2[9],w_z,ALU_control[3],ALU_control[2],c8,ALU_control[1:0],r9,c9);
	alu_1bit a11(src1[10],src2[10],w_z,ALU_control[3],ALU_control[2],c9,ALU_control[1:0],r10,c10);
	alu_1bit a12(src1[11],src2[11],w_z,ALU_control[3],ALU_control[2],c10,ALU_control[1:0],r11,c11);
	alu_1bit a13(src1[12],src2[12],w_z,ALU_control[3],ALU_control[2],c11,ALU_control[1:0],r12,c12);
	alu_1bit a14(src1[13],src2[13],w_z,ALU_control[3],ALU_control[2],c12,ALU_control[1:0],r13,c13);
	alu_1bit a15(src1[14],src2[14],w_z,ALU_control[3],ALU_control[2],c13,ALU_control[1:0],r14,c14);
	alu_1bit a16(src1[15],src2[15],w_z,ALU_control[3],ALU_control[2],c14,ALU_control[1:0],r15,c15);
	alu_1bit a17(src1[16],src2[16],w_z,ALU_control[3],ALU_control[2],c15,ALU_control[1:0],r16,c16);
	alu_1bit a18(src1[17],src2[17],w_z,ALU_control[3],ALU_control[2],c16,ALU_control[1:0],r17,c17);
	alu_1bit a19(src1[18],src2[18],w_z,ALU_control[3],ALU_control[2],c17,ALU_control[1:0],r18,c18);
	alu_1bit a20(src1[19],src2[19],w_z,ALU_control[3],ALU_control[2],c18,ALU_control[1:0],r19,c19);
	alu_1bit a21(src1[20],src2[20],w_z,ALU_control[3],ALU_control[2],c19,ALU_control[1:0],r20,c20);
	alu_1bit a22(src1[21],src2[21],w_z,ALU_control[3],ALU_control[2],c20,ALU_control[1:0],r21,c21);
	alu_1bit a23(src1[22],src2[22],w_z,ALU_control[3],ALU_control[2],c21,ALU_control[1:0],r22,c22);
	alu_1bit a24(src1[23],src2[23],w_z,ALU_control[3],ALU_control[2],c22,ALU_control[1:0],r23,c23);
	alu_1bit a25(src1[24],src2[24],w_z,ALU_control[3],ALU_control[2],c23,ALU_control[1:0],r24,c24);
	alu_1bit a26(src1[25],src2[25],w_z,ALU_control[3],ALU_control[2],c24,ALU_control[1:0],r25,c25);
	alu_1bit a27(src1[26],src2[26],w_z,ALU_control[3],ALU_control[2],c25,ALU_control[1:0],r26,c26);
	alu_1bit a28(src1[27],src2[27],w_z,ALU_control[3],ALU_control[2],c26,ALU_control[1:0],r27,c27);
	alu_1bit a29(src1[28],src2[28],w_z,ALU_control[3],ALU_control[2],c27,ALU_control[1:0],r28,c28);
	alu_1bit a30(src1[29],src2[29],w_z,ALU_control[3],ALU_control[2],c28,ALU_control[1:0],r29,c29);
	alu_1bit a31(src1[30],src2[30],w_z,ALU_control[3],ALU_control[2],c29,ALU_control[1:0],r30,c30);
	alu_1bit a32(src1[31],src2[31],w_z,ALU_control[3],ALU_control[2],c30,ALU_control[1:0],r31,c31);
always @(rst_n,src1,src2,ALU_control,result,r31,c31,r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13,r14,r15,r16,r17,r18,r19,r20,r21,r22,r23,r24,r25,r26,r27,r28,r29,r30) begin
	result = {r31,r30,r29,r28,r27,r26,r25,r24,r23,r22,r21,r20,r19,r18,r17,r16,r15,r14,r13,r12,r11,r10,r9,r8,r7,r6,r5,r4,r3,r2,r1,r0};
	zero = (result == 0);
	cout = (c31) && ( (ALU_control == 'd2) || (ALU_control == 'd6));
	overflow = ( ((ALU_control == 'd2) && (src1[31]==0) && (src2[31]==0) && (r31 == 1)) || 
	((ALU_control == 'd2) && (src1[31]==1) && (src2[31]==1) && (r31 == 0)) || 
	((ALU_control == 'd6) && (src1[31]==0) && (src2[31]==1) && (r31 == 1)) || 
	((ALU_control == 'd6) && (src1[31]==1) && (src2[31]==0) && (r31 == 0)) );
	s_src1 = src1;
	s_src2 = src2;
	if (ALU_control == 'd3) begin //xor
		result = (src1 ^ src2);
	end 
	else if (ALU_control == 'd4) begin //sll
		result = (src1 << src2);
	end
	else if (ALU_control == 'd5) begin //sra
		result = (s_src1 >>> s_src2);
	end
	temp = (src1[31] ^ (~src2[31]));
	set = ( c30 ^ src1[31] ^ (~src2[31]) );
	if (src1 == src2) begin
		set = 0;
	end
	if (overflow) begin
		set = !src1[31];
	end
end
/* Write your code HERE */
endmodule
