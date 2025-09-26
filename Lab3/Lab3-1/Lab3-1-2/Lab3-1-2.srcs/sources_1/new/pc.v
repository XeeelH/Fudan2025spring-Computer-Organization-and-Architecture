`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/22 18:46:13
// Design Name: 
// Module Name: pc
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


module pc(
    input wire clk,
    input wire rst,
    output reg [7:0] pc,
    output wire inst_ce
    );
    
    always @(posedge clk or posedge rst) begin
        if (rst)
            pc <= 8'd0;
        else
            pc <= pc + 8'd1;  // 默认为顺序执行
    end

    assign inst_ce = 1'b1; // 永远使能，或按需修改为状态控制
    
endmodule
