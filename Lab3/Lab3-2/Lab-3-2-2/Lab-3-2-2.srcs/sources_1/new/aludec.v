`timescale 1ns / 1ps


module aludec(
	input wire[5:0] funct,
	input wire[2:0] aluop,
	output reg[2:0] alucontrol
    );
	// add your code here
	always @(funct,aluop) 
	   begin
            case(aluop)
          3'b000: alucontrol <= 3'b010; // add (for lw/sw/addi)
          3'b001: alucontrol <= 3'b110; // subu (for beq/bne)
          3'b011: alucontrol <= 3'b001; // or (for ori)
          3'b100: alucontrol <= 3'b100; // andi
          default:case(funct) // R-type instructions
            6'b100000: alucontrol <= 3'b010; // add
            6'b100010: alucontrol <= 3'b110; // sub
            6'b100100: alucontrol <= 3'b000; // and
            6'b100101: alucontrol <= 3'b001; // or
            6'b101010: alucontrol <= 3'b111; // slt
            default:   alucontrol <= 3'bxxx; // ???
          endcase
      endcase
     end
      
endmodule
