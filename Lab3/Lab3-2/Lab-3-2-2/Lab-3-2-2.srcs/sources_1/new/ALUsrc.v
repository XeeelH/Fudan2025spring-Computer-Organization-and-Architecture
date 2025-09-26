`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/05/05 00:24:27
// Design Name: 
// Module Name: ALUsrc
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


module ALUsrc(
    input [31:0] rd1,
    input [31:0] rd2,
    input [31:0] signImm,
    input alusrc,
    output [31:0] srcA,
    output [31:0] srcB
    );
    
    assign srcA = rd1;
    assign srcB = alusrc ? signImm : rd2;
    
endmodule
