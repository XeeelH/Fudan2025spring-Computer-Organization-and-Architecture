`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/05/04 19:50:56
// Design Name: 
// Module Name: controller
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


module controller(
    input wire clk, rst,
	input wire [5:0] op, funct,
	output wire memtoreg, memwrite,
    output wire [1:0]pcsrc,
    output wire alusrca,
    output wire [1:0] alusrcb,
    output wire regdst, regwrite,
    output wire pcwrcond,
    output wire [2:0] alucontrol,
    output wire irwrite,
    output wire pcwrite,
    output wire iord, extop, brwr
);
    
	wire [2:0] aluop;

	maindec md(clk,reset,op,
           pcwrite,memwrite,irwrite,regwrite,
           alusrca,pcwrcond,iord,memtoreg,regdst,alusrcb,pcsrc,aluop, extop, brwr);
    
    aludec ad(funct, aluop, alucontrol);

endmodule

