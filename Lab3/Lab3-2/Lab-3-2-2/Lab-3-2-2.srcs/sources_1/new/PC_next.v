`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/05/05 00:24:27
// Design Name: 
// Module Name: PC_next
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


module PC_next(
    input wire clk, rst, pcsrc, 
    input wire [31:0] signImm,
    input wire [31:0] curPc, 
    output reg [31:0] nextPc,
    input wire[31:0] instr,
    input wire jump
    );
    
    wire [31:0] pcplus4, pcnext, pcnextbr, pcbranch, Immsh, next;
    
    always @(negedge clk) begin
    if (rst)
        nextPc <= 32'b0;
    else
        nextPc <= next; // 正常的PC更新逻辑
end
    
    adder pcadd1(
        .a(curPc),
        .b(32'b100),
        .y(pcplus4)
    );
    
   sl2 immsh2(
        .a(signImm),
        .y(Immsh)
    );
    
    adder pcadd2(
        .a(pcplus4),
        .b(Immsh),
        .y(pcbranch)
    );
    
    mux2 #(32) pcbrmux(
        .d0(pcplus4), 
        .d1(pcbranch),
        .s(pcsrc),
        .y(pcnextbr)
    );
    
    mux2 #(32) pcmux(
        .d0(pcnextbr), 
        .d1({pcplus4[31:28],instr[25:0],2'b00}),
        .s(jump),
        .y(next)
    );
    
endmodule
