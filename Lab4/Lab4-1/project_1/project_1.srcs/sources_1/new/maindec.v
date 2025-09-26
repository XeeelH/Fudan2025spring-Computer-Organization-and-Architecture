`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/06/02 05:12:24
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


module maindec(input clk, input reset,
               input [5:0] op,
               output pcwrite, memwrite, irwrite, regwrite,
               output alusrca, branch, branchbne, iord, memtoreg, regdst,
               output [1:0] alusrcb, pcsrc,
               output [2:0] aluop,
               output immext);

parameter FETCH   = 4'b0000;
parameter DECODE  = 4'b0001;
parameter MEMADR  = 4'b0010;
parameter MEMRD   = 4'b0011;
parameter MEMWB   = 4'b0100;
parameter MEMWR   = 4'b0101;
parameter RTYPEEX = 4'b0110;
parameter RTYPEWB = 4'b0111;
parameter BEQEX   = 4'b1000;
parameter ADDIEX  = 4'b1001;
parameter IWB     = 4'b1010;
parameter JEX     = 4'b1011;
parameter BNEEX   = 4'b1100;
parameter ANDIEX  = 4'b1101;
parameter ORIEX   = 4'b1110;

parameter LW    = 6'b100011;
parameter SW    = 6'b101011;
parameter RTYPE = 6'b000000;
parameter BEQ   = 6'b000100;
parameter BNE   = 6'b000101;
parameter ADDI  = 6'b001000;
parameter ANDI  = 6'b001100;
parameter ORI   = 6'b001101;
parameter J     = 6'b000010;

reg [3:0] state, nextstate;
reg [17:0] controls;

// state register
always @(posedge clk or posedge reset)
    if (reset)
        state <= FETCH;
    else
        state <= nextstate;

// next state logic
always @(*) begin
    case (state)
        FETCH: nextstate = DECODE;
        DECODE:
            case (op)
                LW, SW:        nextstate = MEMADR;
                RTYPE:         nextstate = RTYPEEX;
                BEQ:           nextstate = BEQEX;
                BNE:           nextstate = BNEEX;
                ADDI:          nextstate = ADDIEX;
                ANDI:          nextstate = ANDIEX;
                ORI:           nextstate = ORIEX;
                J:             nextstate = JEX;
                default:       nextstate = 4'bxxxx;
            endcase
        MEMADR:
            case (op)
                LW:            nextstate = MEMRD;
                SW:            nextstate = MEMWR;
                default:       nextstate = 4'bxxxx;
            endcase
        MEMRD:      nextstate = MEMWB;
        MEMWB:      nextstate = FETCH;
        MEMWR:      nextstate = FETCH;
        RTYPEEX:    nextstate = RTYPEWB;
        RTYPEWB:    nextstate = FETCH;
        BEQEX:      nextstate = FETCH;
        BNEEX:      nextstate = FETCH;
        ADDIEX:     nextstate = IWB;
        ANDIEX:     nextstate = IWB;
        ORIEX:      nextstate = IWB;
        IWB:        nextstate = FETCH;
        JEX:        nextstate = FETCH;
        default:    nextstate = 4'bxxxx;
    endcase
end

// output logic
assign {immext, branchbne, pcwrite, memwrite, irwrite, regwrite,
        alusrca, branch, iord, memtoreg, regdst,
        alusrcb, pcsrc, aluop} = controls;

always @(*) begin
    case (state)
        FETCH:     controls = 18'h0A020;
        DECODE:    controls = 18'h00060;
        MEMADR:    controls = 18'h00840;
        MEMRD:     controls = 18'h00200;
        MEMWB:     controls = 18'h01100;
        MEMWR:     controls = 18'h04200;
        RTYPEEX:   controls = 18'h00802;
        RTYPEWB:   controls = 18'h01080;
        BEQEX:     controls = 18'h00c09;
        BNEEX:     controls = 18'h10809;
        ADDIEX:    controls = 18'h00840;
        IWB:       controls = 18'h01000;
        ANDIEX:    controls = 18'h20844;
        ORIEX:     controls = 18'h20843;
        JEX:       controls = 18'h08010;
        default:   controls = 18'hxxxxx;
    endcase
end

endmodule

