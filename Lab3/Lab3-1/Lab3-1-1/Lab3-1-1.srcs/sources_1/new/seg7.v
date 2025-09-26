`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/16 09:15:47
// Design Name: 
// Module Name: seg7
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


module seg7(
    input wire [3:0]din,
    output reg [6:0]dout
    );
 
    always@(*)
    case(din)
    // TODO 七段数码管的解码
        'h0: dout = 7'b0000001; 
        'h1: dout = 7'b1001111; 
        'h2: dout = 7'b0010010; 
        'h3: dout = 7'b0000110; 
        'h4: dout = 7'b1001100; 
        'h5: dout = 7'b0100100; 
        'h6: dout = 7'b0100000; 
        'h7: dout = 7'b0001111; 
        'h8: dout = 7'b0000000; 
        'h9: dout = 7'b0000100; 
        'hA: dout = 7'b0001000; 
        'hB: dout = 7'b1100000; 
        'hC: dout = 7'b0110001; 
        'hD: dout = 7'b1000010; 
        'hE: dout = 7'b0110000; 
        'hF: dout = 7'b0111000; 
        default: dout = 7'b1111111;
    endcase
    
    
endmodule
