`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/03/12 09:10:39
// Design Name: 
// Module Name: test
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


module test();
    reg         clk;
    reg  [31:0] a, b;
    reg  [2:0]  op;
    wire  [31:0] result;
    wire         cout;
    
    ALU_Seq alu(
    .clk(clk),
    .A(a),
    .B(b),
    .op(op),
    .result(result),
    .cout(cout)
    );
    
    always #5 clk = ~clk;
    
    initial begin
        clk = 0;
        $display("¿ªÊ¼ ALU ²âÊÔ...");  
        a = 0; b = 0; op = 3'b000;
        #10;
        // ²âÊÔ 1:  5 + 3 = 8£¬cout=0
        a = 32'b101; b = 32'b11;
        #10;
        
        // ²âÊÔ 2:  FFFFFFFF + 1 = 0£¬cout=1
        a = 32'hFFFFFFFF; b = 32'b1; 
        #10;
        
        // ²âÊÔ 3:  5 - 3 = 2£¬cout=0
        a = 32'b101; b = 32'b11; op = 3'b001;
        #10;
        
        // ²âÊÔ 4:  3 - 5 = FFFFFFFE£¬cout=1
        a = 32'b11; b = 32'b101; 
        #10;

        // ²âÊÔ 5:  5 * 3 = 15£¬cout=0
        a = 32'b101; b = 32'b11; op = 3'b010;
        #10;
        
        // ²âÊÔ 6:  5 & 3 = 1£¬cout=0
       op = 3'b011;
        #10;
        
        // ²âÊÔ 7:  5 | 3 = 7£¬cout=0
       op = 3'b100;
        #10;
        
        // ²âÊÔ 8:  5 ^ 3 = 6£¬cout=0
        op = 3'b101;
        #10;
        
        // ²âÊÔ 9:  ~5 = FFFFFFFA£¬cout=0
       op = 3'b110;
        #10;
        
        // ²âÊÔ 10:  5 >> 1 = 2£¬cout=0
        b = 32'b1; op = 3'b111;
        #10;
        
        $display("²âÊÔÍê³É£¡");
        $stop; // ½áÊø·ÂÕæ
    end
endmodule
