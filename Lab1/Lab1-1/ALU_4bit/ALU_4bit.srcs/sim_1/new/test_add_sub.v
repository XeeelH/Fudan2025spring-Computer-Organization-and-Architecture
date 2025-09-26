`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/02/18 11:23:20
// Design Name: 
// Module Name: test_add_sub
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
/////////////////////////////////////////////////////////////////////////////////

module test_add_sub;
    reg [3:0] a;
    reg [3:0] b;
    //reg sub;
    wire [3:0] sum;
    //wire cout;
    wire overflow;
    // 实例化加减法模块
    add_sub_4bit uut (
        .a(a),
        .b(b),
        //.sub(sub),
        .sum(sum),
        //.cout(cout),
        .overflow(overflow)
    );

    initial begin
        //sub = 0;
        a = 4'b0100; // 最高位为符号位 4
        b = 4'b0101; // 5
        #10;
        $display("溢出测试: %b + %b = %b, overflow=%b", a, b, sum, overflow);

        //sub = 0;
        a = 4'b1011;// -5 
        b = 4'b1100;// -4 
        #10;
        $display("溢出测试: %b + %b = %b, overflow=%b", a, b, sum, overflow);
    end
endmodule
