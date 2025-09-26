`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/05/04 19:50:56
// Design Name: 
// Module Name: mips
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


module mips(
	input wire clk,rst,
	output wire[31:0] pc,
	output wire memwrite,
	output wire[31:0] aluout,writedata,
	input wire[31:0] readdata,
	output wire iord
    );
	wire memtoreg,alusrca,regdst,regwrite,pcwrcond,zero,pcwr,irwr,pcen, extop, overflow, brwr;
	wire [31:0] instr;
	wire [1:0] alusrcb, pcsrc;
	wire [2:0] alucontrol;
	
    
	controller c(clk, rst, instr[31:26],instr[5:0],
	             memtoreg, memwrite,pcsrc,
                 alusrca,alusrcb, regdst, regwrite,pcwrcond,
                 alucontrol,irwr,pcwr,iord, extop, brwr);
	
	datapath dp(clk,rst,memtoreg,pcsrc,
                alusrca,alusrcb,regdst,regwrite,
                alucontrol,
                zero, pc, instr,
                aluout, writedata, readdata, pcen, extop, overflow, brwr, irwr);
                
    assign pcen = (zero&pcwrcond)|pcwr;
endmodule

