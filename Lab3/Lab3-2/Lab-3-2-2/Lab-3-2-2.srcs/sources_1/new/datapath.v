`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/05/04 19:50:56
// Design Name: 
// Module Name: datapath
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


module datapath(
	input wire clk,rst,
	input wire memtoreg,
	input wire [1:0] pcsrc,
	input wire alusrca,
	input wire [1:0] alusrcb,
	input wire regdst,
	input wire regwrite,
	input wire [2:0] alucontrol,
	output wire zero,
	output wire [31:0] pc,
	output wire [31:0] instr,
	output wire [31:0] aluout,writedata,
	input wire [31:0] readdata,
	input wire pcen,
	input wire extop,
	output wire overflow,
	input wire brwr,
	input wire irwr
    );
	
	//add your code here
    wire [4:0] writereg;
    wire [31:0] pcnext, pcjump;
    wire [31:0] signimm, zeroimm, final_imm;
    wire [31:0] immsh;
    wire [31:0] srca, srcb;
    wire [31:0] rd1,rd2,a,data,wd3,aluresult;
    
    floprE #(32) ir(~clk, rst, irwr, readdata, instr); // IR register
    
    // next PC  logic
    
    floprE #(32) pcreg(
        .clk(clk), 
        .rst(rst),
        .en(pcen),
        .d(pcnext),
        .q(pc)
    );
    
    signext se(
        .a(instr[15:0]),
        .y(signimm)
    );
    
    zeroext ze(
        .a(instr[15:0]),
        .y(zeroimm)
    );
    
    mux2 #(32) immmux(
        .d0(zeroimm),    // ¡„¿©’π
        .d1(signimm),    // ∑˚∫≈¿©’π
        .s(extop),
        .y(final_imm)
    );
    
    sl2 immsh2(
        .a(final_imm),
        .y(immsh)
    );
    
    // register file logic
    
    regfile rf(
        .clk(clk),
        .we3(regwrite&~overflow),
        .ra1(instr[25:21]), 
        .ra2(instr[20:16]), 
        .wa3(writereg),
        .wd3(wd3),
        .rd1(rd1), 
        .rd2(rd2)
    );
    
    flopr2 #(32) f1(clk,rst,rd1,rd2,a,writedata);
    
    mux2 #(5) wrmux(
        .d0(instr[20:16]), 
        .d1(instr[15:11]),
        .s(regdst),
        .y(writereg)
    );
    
    // ALU logic
    mux2 #(32) srcamux(pc,a,alusrca,srca);
    
    mux4 #(32) srcbmux(
        .d0(writedata), 
        .d1(32'd4),
        .d2(final_imm),
        .d3(immsh),
        .s(alusrcb),
        .y(srcb)
    );
    
    assign pcjump={pc[31:28],instr[25:0],2'b00};
    
    mux4#(32) pcmux(pcjump,aluresult,aluout,0,pcsrc,pcnext);
    
    alu alu(
        .a(srca), 
        .b(srcb),
        .op(alucontrol),
        .y(aluresult),
        .overflow(overflow),
        .zero(zero)
    );
    
    floprE #(32) f2(clk,rst,brwr,aluresult,aluout);
    
    flopr #(32) f3(clk,rst,readdata,data);
    
    mux2 #(32) datamux(
        .d0(aluresult), 
        .d1(data),
        .s(memtoreg),
        .y(wd3)
    );
    
endmodule

