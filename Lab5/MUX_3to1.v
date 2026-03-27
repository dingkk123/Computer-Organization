`timescale 1ns/1ps

module MUX_3to1(
    input       [32-1:0] data0_i,
    input       [32-1:0] data1_i,
    input       [32-1:0] data2_i,
    input       [ 2-1:0] select_i,
    output  reg [32-1:0] data_o
);
/* Write your code HERE */
always@(data0_i,data1_i,data2_i,select_i)begin
    if(select_i == 0) data_o = data0_i;
    else if(select_i == 1) data_o = data1_i;
    else if(select_i == 2) data_o = data2_i;
end
endmodule

