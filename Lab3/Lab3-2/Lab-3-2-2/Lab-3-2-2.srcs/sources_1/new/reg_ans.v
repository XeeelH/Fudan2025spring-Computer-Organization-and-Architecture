`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/05/05 00:24:27
// Design Name: 
// Module Name: reg_ans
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


module reg_ans(
    input  [31:0] aluRes,
    input  [31:0] readData,
    input         memtoreg,
    input         regdst,
    input  [4:0]  ra2,      // instr[20:16]
    input  [4:0]  temp,     // instr[15:11]
    output [31:0] res,      // 写入寄存器的数据
    output [4:0]  ra3       // 写入寄存器的地址
);

    assign res = memtoreg ? readData : aluRes;
    assign ra3 = regdst ? temp : ra2;

endmodule
