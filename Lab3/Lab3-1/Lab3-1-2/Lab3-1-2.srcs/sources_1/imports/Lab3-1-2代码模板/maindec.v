`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2017/10/23 15:21:30
// Design Name: 
// Module Name: maindec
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


module maindec(
	input wire[5:0] op,
	output wire memtoreg,memwrite,
	output wire branch,alusrc,
	output wire regdst,regwrite,
	output wire jump,
	output wire[1:0] aluop
    );
	
	reg [7:0] controls;
    assign {regwrite, regdst, alusrc, branch, memwrite, memtoreg, aluop} = controls;
    
   always @(*) begin
    case(op)
        6'b000000: controls = 8'b11000010; // RTYPE
        6'b100011: controls = 8'b10100100; // LW
        6'b101011: controls = 8'b00101000; // SW
        6'b000100: controls = 8'b00010001; // BEQ
        6'b001000: controls = 8'b10100000; // ADDI
        6'b000010: controls = 8'b00000000; // J
        default:   controls = 8'bxxxxxxxx; // illegal op
    endcase
end
	
endmodule
