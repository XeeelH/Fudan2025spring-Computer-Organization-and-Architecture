`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/05/04 19:50:56
// Design Name: 
// Module Name: top
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module top(
	input wire clk,rst,
	output wire[31:0] writedata,dataadr,
	output wire memwrite
    );

	wire [31:0] pc;
	wire [31:0] instr,data,readdata;
	wire iord;
	
	mips mips(clk,rst,pc,memwrite,dataadr,writedata,readdata, iord);
    //create imem and dmem by yourself
	inst_mem  imem(.clka(clk),.addra(pc[9:2]),.douta(instr));
	data_mem dmem(clk, 1, memwrite,dataadr[7:0],writedata,data);
	mux2#(32) readdatamux(instr, data, iord, readdata); // 选择是读指令I or 数据D
	
endmodule

