`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/05/22 17:51:27
// Design Name: 
// Module Name: floprE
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


module floprE #(parameter WIDTH = 8)
(   input wire clk,rst, 
    input wire en, 
    input wire[WIDTH-1:0] d, 
    output reg[WIDTH-1:0] q 
); 

always @(posedge clk,posedge rst) begin 
    if(rst) q <= 0; 
    else begin 
        if(en) q <= d; // 带使能的触发器
        else  q <= q; 
    end 
end 

endmodule
