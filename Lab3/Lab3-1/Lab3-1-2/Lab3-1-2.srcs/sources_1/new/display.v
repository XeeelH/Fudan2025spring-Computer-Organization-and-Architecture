`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/22 20:16:51
// Design Name: 
// Module Name: display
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


module display(
    input wire clk,rst,
    input wire [31:0]s,
    output wire [6:0]seg,
    output reg [7:0]ans
    );
    reg [20:0]count;    // 用于时钟分频，原始时钟信号有100MHZ，思考为什么要分频，以及怎么分频
    reg [4:0]digit; 
    
    // TODO 怎么依次亮起不同的数码管
    wire [2:0] m;
    assign m = count[20:18];
    
    always @(*)
    if(rst) digit = 5'b00000;
    else case(m)
       0 :  digit = {1'b0, s[3:0]};
       1 :  digit = {1'b0, s[7:4]};
       2 :  digit = {1'b0, s[11:8]};
       3 :  digit = {1'b0, s[15:12]};
       4 :  digit = {1'b0, s[19:16]};
       5 :  digit = {1'b0, s[23:20]};
       6 :  digit = {1'b0, s[27:24]};
       7 :  digit = {1'b0, s[31:28]};
       default : digit = 5'b00000;
    endcase
    
    always @(*)
        case(m)
            0:  ans = 8'b11111110;
            1:  ans = 8'b11111101;
            2:  ans = 8'b11111011;
            3:  ans = 8'b11110111;
            4:  ans = 8'b11101111;
            5:  ans = 8'b11011111;
            6:  ans = 8'b10111111;
            7:  ans = 8'b01111111;
            default: ans = 8'b11111111;
        endcase
    
    always @(posedge clk) begin
        count <= count + 1;      // 时钟分频器
    end
    
    
    seg7 U4(.din(digit),.dout(seg));
endmodule
