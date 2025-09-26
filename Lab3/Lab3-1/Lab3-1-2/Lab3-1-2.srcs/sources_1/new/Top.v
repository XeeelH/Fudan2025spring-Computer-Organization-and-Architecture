`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/22 19:07:21
// Design Name: 
// Module Name: Top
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


module Top(
    input wire CLK100MHZ,
    input wire reset,
    output [10:0] LED,
    output [7:0] ans, //select for seg
    output [6:0] seg  //segment digital
    );

    wire lclk;
    wire [7:0] pc;
    wire [31:0] instr;
    wire inst_ce;
    wire memtoreg, memwrite, alusrc, regdst, regwrite, jump, pcsrc, zero, branch;
    wire [2:0] alucontrol;
    
    
    clk_div c1(
    .hclk(CLK100MHZ),
    .rst(reset),
    .lclk(lclk)
    );
    
    pc p1(
    .clk(lclk),
    .rst(reset),
    .pc(pc),
    .inst_ce(inst_ce)
    );
    
    Addr I1(
    .lclk(lclk),
    .ENA(inst_ce),
    .ADDRA(pc),
    .Inst(instr)
    );
    
    controller c(
        .op(instr[31:26]), 
        .funct(instr[5:0]),
        .zero(zero),
        .memtoreg(memtoreg),
        .memwrite(memwrite),
        .pcsrc(pcsrc), 
        .alusrc(alusrc),
        .regdst(regdst), 
        .regwrite(regwrite),
        .jump(jump),
        .alucontrol(alucontrol),
        .branch(branch)
    );
    
    assign LED = {alucontrol, branch,jump, regwrite, regdst, alusrc, pcsrc, memwrite, memtoreg};
    display U2(.clk(CLK100MHZ),.rst(reset),.s(instr),.ans(ans),.seg(seg));
    
endmodule