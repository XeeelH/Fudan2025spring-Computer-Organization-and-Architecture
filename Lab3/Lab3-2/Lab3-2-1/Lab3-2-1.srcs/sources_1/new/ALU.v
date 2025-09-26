`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/05/04 13:45:45
// Design Name: 
// Module Name: ALU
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


module ALU(
    input wire [31:0] num1,
    input wire [31:0] num2,
    input wire [2:0] ALUctr,
    output reg [31:0] result
    );
                                
    always @(*) begin
    case(ALUctr)
        // 根据op实现不同的ALU功能  
        // 000: 加法 
        3'b000 : result = num1 + num2;
        // 001: 减法 
        3'b001 : result = num1 - num2;
        // 010: 按位与  
        3'b010 : result = num1 & num2;
        // 011: 按位或  
        3'b011 : result = num1 | num2;
        // 100: 按位取反 
        3'b100 : result = ~num1;
        // 101: 比较大小 
        3'b101 : result = ($signed(num1) > $signed(num2))? 32'h01 : 32'h0;
       default: result = 32'h0;
    endcase
    end
    
    
endmodule
