`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/22 18:52:35
// Design Name: 
// Module Name: Addr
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


module Addr(
    input         lclk,
    input         ENA,
    input  [7:0]  ADDRA,
    output [31:0] Inst
    );
    
Ins_Rom R1 (
  .clka(lclk),    // input wire clka
  .ena(ENA),      // input wire ena
  .addra(ADDRA),  // input wire [7 : 0] addra
  .douta(Inst)  // output wire [31 : 0] douta
);
    
endmodule