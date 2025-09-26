module ALU(
    input [31:0] SrcA,
    input [31:0] SrcB,
    input [2:0] ALUControl,
    output reg [31:0] ALUResult,
    output Zero
);

assign Zero = (ALUResult == 0) ? 1'b1 : 1'b0;

always @(*) begin
    case (ALUControl)
        3'b000: ALUResult = SrcA & SrcB; // and
        3'b001: ALUResult = SrcA | SrcB; // or
        3'b010: ALUResult = SrcA + SrcB; // add
        3'b111: ALUResult = (SrcA < SrcB) ? 32'b1 : 32'b0; // slt
        3'b110: ALUResult = SrcA - SrcB; // sub
        default: ALUResult = 32'b0; // safety default
    endcase
end

endmodule
