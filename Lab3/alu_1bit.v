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

/* Write your code HERE */
wire acum,bcum,out,acom,bcom;
reg s0,s1,s2,s3;
assign acom = ~src1;			//src1's compliment
assign bcom = ~src2;			//src2's compliment
MUX2to1 MUX1(src1,acom,Ainvert,acum);
					//send the select,src,compliment into the mux2to1
MUX2to1 MUX2(src2,bcom,Binvert,bcum);

always @(acum,bcum,cin,less)
begin
	s0 <= acum & bcum;//and
	s1 <= acum | bcum;//or
	s2 <= (acum ^ bcum) ^ cin;//add
	s3 <= less;//slt
	if(operation == 2'b10 || operation == 2'b11)//only add/sub need to calculate 
	begin					    //the carryout
		cout <= (acum & cin) | (acum & bcum) | (bcum & cin);
	end
	else
	begin
		cout <= 0;
	end
end

MUX4to1 ans(s0,s1,s2,s3,operation,out);//send the s0,s1,s2,s3 and the select into the mux4to1

always @(*)
begin
	result <= out;
end

endmodule

