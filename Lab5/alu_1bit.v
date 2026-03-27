`timescale 1ns/1ps

module alu_1bit(
	input				src1,       //1 bit source 1  (input)
	input				src2,       //1 bit source 2  (input)
	input				less,       //1 bit less      (input)
	input 				Ainvert,    //1 bit A_invert  (input)
	input				Binvert,    //1 bit B_invert  (input)
	input 				cin,        //1 bit carry in  (input)
	input 	    [2-1:0] operation,  //2 bit operation (input)
	output reg          result,     //1 bit result    (output)
	output reg          cout        //1 bit carry out (output)
	);
wire w2,w3,w7;
reg test;
reg w4,w5,w6;
MUX2to1 a(src1,~src1,Ainvert,w2);
MUX2to1 b(src2,~src2,Binvert,w3);
always @(src1,src2,less,Ainvert,Binvert,cin,operation[0],operation[1],w7,w2,w3)begin
	w4 = w2 && w3;
	w5 = w2 || w3;
	test = ( w2 ^ w3);
	w6 = (cin ^ test);
	result = w7;
	cout = ( (cin && (w2 || w3) ) || ((!cin) && (w2 && w3)));
end
MUX4to1 c( (w2&&w3),(w2||w3),w6,less,operation,w7 );
/* Write your code HERE */

endmodule
