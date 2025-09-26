`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/22 19:47:08
// Design Name: 
// Module Name: pc_adder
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


module pc_adder (
    input  wire [31:0] pc_in,     // 当前 PC 值
    input  wire [31:0] offset,    // 一般为 32'h4
    output wire [31:0] pc_next    // 计算结果
);

    assign pc_next = pc_in + offset;

endmodule
