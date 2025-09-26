module mips(input clk, reset,
            output [31:0] pc,
            output memwrite,
            output [31:0] adr, writedata,
            input [31:0] readdata,
            output iord);

wire memtoreg, alusrca, regdst, regwrite, branch, branchbne, zero, pcwrite, irwrite, pcen, immext;
wire [31:0] instr;
wire [1:0] alusrcb, pcsrc;
wire [2:0] alucontrol;

flopenr #(32) ir(clk, reset, irwrite, readdata, instr);

controller c(clk, reset, instr[31:26], instr[5:0],
             memtoreg, memwrite, pcsrc,
             alusrca, alusrcb, regdst, regwrite, branch, branchbne,
             alucontrol, irwrite, pcwrite, iord, immext);

datapath dp(clk, reset, memtoreg, pcsrc,
            alusrca, alusrcb, regdst, regwrite,
            alucontrol,
            zero, pc, instr,
            adr, writedata, readdata, pcen, immext);

assign pcen = pcwrite | (branch & zero) | (branchbne & ~zero);

endmodule
