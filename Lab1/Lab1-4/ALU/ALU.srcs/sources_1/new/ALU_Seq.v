`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/03/12 08:37:08
// Design Name: 
// Module Name: ALU_Seq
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


module ALU_Seq(
    input  clk,
    input  [31:0] A,
    input  [31:0] B,
    input  [2:0] op,
    output  reg [31:0] result,
    output  reg       cout 
    );
    
    reg [32:0] temp;
    
    parameter add = 3'b000, sub = 3'b001, mul = 3'b010, and_op = 3'b011, or_op = 3'b100, 
               xor_op = 3'b101, not_op = 3'b110, Rshift = 3'b111; 
    
    always @(posedge clk)
    begin
        cout = 0;
        case (op)
            add : begin
                temp = A + B;
                result = temp[31:0];
                cout = temp[32];
                end
            sub : begin
                temp = A - B;
                result = temp[31:0];
                cout = temp[32];
                end
            mul : begin
                temp = A * B;
                result = temp[31:0];
                end
            and_op : begin
                result = A & B;
                end
            or_op : begin
                result = A | B;
                end
            xor_op : begin
                result = A ^ B;
                end
            not_op : begin
                result = ~A;
                end
            Rshift : begin
                result = A >> B;
                end
        endcase
    end
endmodule
