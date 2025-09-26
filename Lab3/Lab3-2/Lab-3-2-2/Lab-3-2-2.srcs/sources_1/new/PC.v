`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/05/05 00:24:27
// Design Name: 
// Module Name: PC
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


module PC(
    input wire clk,reset,
    input wire [31:0] nextPc,
    output wire [31:0] curPc
    );
    
    flopr #(32) pcreg(
        .clk(clk), 
        .rst(reset),
        .d(nextPc),
        .q(curPc)
    );
    
endmodule
