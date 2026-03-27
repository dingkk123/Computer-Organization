module MUX2to1(
	input      src1,
	input      src2,
	input	   select,
	output reg result
	);
/* Write your code HERE */

always @(src1,src2,select)
begin
	if(select == 1'b0)
		result <= src1;
	else
		result <= src2;	
end
endmodule
