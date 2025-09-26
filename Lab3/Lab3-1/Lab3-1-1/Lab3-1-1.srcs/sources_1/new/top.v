`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/16 09:09:56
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
    input clk,
    input rst,
    input [7:0] SW,
    input [7:0] num1,
    output [7:0] ans, //select for seg
    output [6:0] seg  //segment digital
    );
    
    wire [31:0] result;
    
   Ins_Rom R1(
  .clka(clk),    // input wire clka
  .addra(SW),  // input wire [7 : 0] addra
  .douta(result)  // output wire [31 : 0] douta
);

    display U2(.clk(clk),.rst(rst),.s(result),.ans(ans),.seg(seg));
  
endmodule
