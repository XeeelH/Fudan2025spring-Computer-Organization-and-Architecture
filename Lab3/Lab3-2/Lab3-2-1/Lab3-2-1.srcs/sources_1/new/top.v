`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/05/04 13:57:11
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
    input           clk,
    // READ PORT 1
    input   [4:0]   raddr1,
    // READ PORT 2
    input   [4:0]   raddr2,
    // WRITE PORT
    input           we,         // write enable, HIGH valid
    input   [4:0]   waddr,
    input   [2:0]   aluctr,
    output  [31:0]  result,
    output  [31:0]  busW,
    output [31:0] busA,
    output [31:0] busB,
    input           MemtoReg
    );
    
    wire [31:0]  rdata1;
    wire [31:0]  rdata2;
    wire [31:0] wdata;
    
    regfile rf(
        .clk(clk),
        .raddr1(raddr1),
        .rdata1(rdata1),
        .raddr2(raddr2),
        .rdata2(rdata2),
        .we(we),
        .waddr(waddr),
        .wdata(wdata)
    );
    
    ALU alu(
        .num1(rdata1),
        .num2(rdata2),
        .ALUctr(aluctr),
        .result(result)
    );
    
    assign wdata = (MemtoReg==1)? 32'b1: result;
    assign busW = wdata;
    assign busA = rdata1;
    assign busB = rdata2;
    
endmodule
