`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/05/04 19:50:56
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
    input clk,
    input reset,
    input [5:0] op,
    output wire pcwrite, memwrite, irwrite, regwrite,
    output wire alusrca, pcwrcond, iord, memtoreg, regdst,
    output wire [1:0] alusrcb, pcsrc,
    output wire [2:0] aluop,
    output wire extop,
    output wire brwr
);

parameter IFETCH     = 4'b0000;
parameter DECODE     = 4'b0001;
parameter BRFINISH   = 4'b0010;
parameter JUMPFINISH = 4'b0011;
parameter ORIEXEC    = 4'b0100;
parameter ORIFINISH  = 4'b0101;
parameter REXEC      = 4'b0110;
parameter RFINISH    = 4'b0111;
parameter MEMADR     = 4'b1000;
parameter SWFINISH   = 4'b1001;
parameter MEMFETCH   = 4'b1010;
parameter LWFINISH   = 4'b1011;
parameter ADDIEXEC   = 4'b1100;
parameter ADDIFINISH = 4'b1101;
//parameter IRWRITE    = 4'b1110;
parameter BEQEX      = 4'b1110;

parameter LW     = 6'b100011;
parameter SW     = 6'b101011;
parameter RTYPE  = 6'b000000;
parameter BEQ    = 6'b000100;
parameter ORI    = 6'b001101;
parameter ADDI   = 6'b001000;
parameter JUMP   = 6'b000010;

reg [3:0] state, nextstate;
reg [17:0] controls;

// State register
always @(posedge clk or posedge reset) begin
    if (reset)
        state <= IFETCH;
    else
        state <= nextstate;
end

// Next state logic
always @(*) begin
    case (state)
        IFETCH: nextstate = DECODE; // 0
        //IRWRITE:nextstate = DECODE;
        DECODE: begin // 1
            case (op)
                LW:     nextstate = MEMADR;
                SW:     nextstate = MEMADR;
                RTYPE:  nextstate = REXEC;
                BEQ:    nextstate = BEQEX;
                ORI:    nextstate = ORIEXEC;
                ADDI:   nextstate = ADDIEXEC;
                JUMP:   nextstate = JUMPFINISH;
                default:nextstate = IFETCH;
            endcase
        end
        BEQEX: nextstate = BRFINISH;
        BRFINISH: nextstate = IFETCH; // 2
        JUMPFINISH: nextstate = IFETCH; // 3
        ORIEXEC: nextstate = ORIFINISH; // 4
        ORIFINISH: nextstate = IFETCH; // 5
        REXEC: nextstate = RFINISH; // 6
        RFINISH: nextstate = IFETCH; // 7
        MEMADR: begin // 8
            case (op)
                LW: nextstate = MEMFETCH;
                SW: nextstate = SWFINISH;
                default: nextstate = IFETCH;
            endcase
        end
        SWFINISH: nextstate = IFETCH; // 9
        MEMFETCH: nextstate = LWFINISH; // 10 a
        LWFINISH: nextstate = IFETCH; // 11 b
        ADDIEXEC: nextstate = ADDIFINISH; // 12 c
        ADDIFINISH: nextstate = IFETCH; // 13 d
        default:   nextstate = IFETCH;
    endcase
end

assign {pcwrite, alusrca, alusrcb, memtoreg, regwrite, 
                   regdst, memwrite, irwrite, extop, pcsrc, aluop, pcwrcond, iord, brwr} = controls;

// Output logic
always @(*) begin
    case (state)
        IFETCH:     controls = 18'b100100001001000000;
        //IRWRITE:    controls = 18'b000000001000000000;
        DECODE:     controls = 18'b001100000100000001;
        BEQEX:      controls = 18'b010000000000001000;
        BRFINISH:   controls = 18'b000000000010001100;
        JUMPFINISH: controls = 18'b100000000000000000;
        ORIEXEC:    controls = 18'b011000000000011000; 
        ORIFINISH:  controls = 18'b011001000000011000;
        REXEC:      controls = 18'b010000100000111000;
        RFINISH:    controls = 18'b010001100000111000;
        MEMADR:     controls = 18'b011000000100000010;
        SWFINISH:   controls = 18'b011000010100000010;
        MEMFETCH:   controls = 18'b011010000100000010;  
        LWFINISH:   controls = 18'b011011000100000010;  
        ADDIEXEC:   controls = 18'b011000000100000000;  
        ADDIFINISH: controls = 18'b011001000100000000;
        default:    controls = 18'b000000000000000000; // safe default
   endcase
   end

endmodule
