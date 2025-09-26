`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/02/26 08:30:24
// Design Name: 
// Module Name: mux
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


module mux;
    reg [1:0] a;
    reg [1:0] b;
    reg sign;
    wire res;
    mux(.a(a),
        .b(b),
        .sign(sign),
        .out(res));
        
   initial begin
    a = 10;
    b = 01;
    sign = 1;
    #10
    $display("a = %b, b =%b, sign = 1 时选择 %b",a,b,res);
    
    a = 10;
    b = 01;
    sign = 0;
    #10
    $display("a = %b, b =%b, sign = 0 时选择 %b",a,b,res);
    end
endmodule
