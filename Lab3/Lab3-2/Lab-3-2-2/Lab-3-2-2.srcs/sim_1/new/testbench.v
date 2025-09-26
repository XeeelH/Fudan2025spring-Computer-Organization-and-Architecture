`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/05/04 23:51:51
// Design Name: 
// Module Name: testbench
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

module testbench();
	reg clk;
	reg rst;

	wire[31:0] writedata,dataadr, PC, instr;
	wire memwrite;
	top top(clk,rst,writedata,dataadr,memwrite, PC, instr);

	initial begin
		rst <= 1;
		#22;
		rst <= 0;
	end

	always begin
		clk <= 1;
		#5;
		clk <= 0;
		#5;
	
	end

	always @(negedge clk) begin
		if(memwrite) begin
			if(dataadr === 84 & writedata === 7) begin
				/* code */
				$display("Simulation succeeded");
				$stop;
			end
			else if(dataadr !== 80)begin
                $display("Simulation failed");
                $stop;
            end
		end
	end
endmodule

