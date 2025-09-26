`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/22 18:52:35
// Design Name: 
// Module Name: clk_div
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


module clk_div (
    input wire hclk,      // 100 MHz 时钟输入
    input wire rst,         // 同步复位，高电平有效
    output reg lclk      // 1 Hz 时钟输出
);

    // 计算分频系数: 100_000_000 / 2 = 50_000_000
    parameter DIV_COUNT = 50_000_000;

    reg [25:0] counter = 0; // 26位足够计数到50_000_000

    always @(posedge hclk) begin
        if (rst) begin
            counter <= 0;
            lclk <= 0;
        end else begin
            if (counter == DIV_COUNT - 1) begin
                counter <= 0;
                lclk <= ~lclk; // 翻转输出，实现1Hz
            end else begin
                counter <= counter + 1;
            end
        end
    end

endmodule

