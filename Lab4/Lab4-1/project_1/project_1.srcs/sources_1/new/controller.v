module controller(input clk, reset,
                  input [5:0] op, funct,
                  output memtoreg, memwrite,
                  output [1:0] pcsrc,
                  output alusrca,
                  output [1:0] alusrcb,
                  output regdst, regwrite,
                  output branch, branchbne,
                  output [2:0] alucontrol,
                  output irwrite,
                  output pcwrite,
                  output iord, immext);

wire [2:0] aluop;

maindec md(clk, reset, op,
           pcwrite, memwrite, irwrite, regwrite,
           alusrca, branch, branchbne, iord, memtoreg, regdst, alusrcb, pcsrc, aluop, immext);

aludec ad(funct, aluop, alucontrol);

endmodule
