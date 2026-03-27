module MUX4to1(
	input			src1,
	input			src2,
	input			src3,
	input			src4,
	input   [2-1:0] select,
	output reg		result
	);
always @(src1,src2,src3,src4,select) begin
	if(select == 'd3) begin
		result = src4;
	end
	else if (select =='d2) begin
		result = src3;
	end
	else if (select =='d1) begin
		result = src2;
	end
	else if (select =='d0) begin
		result = src1;
	end
end
endmodule
