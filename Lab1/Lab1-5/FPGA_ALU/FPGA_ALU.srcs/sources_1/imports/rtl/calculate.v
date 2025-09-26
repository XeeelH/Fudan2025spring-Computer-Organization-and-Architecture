`timescale 1ns / 1ps

module calculate(
    input wire [7:0] num1,
    input wire [2:0] op,
    output reg [31:0] result
    );
    wire [31:0] num2;
    wire [31:0] Sign_extend;
    assign num2 = 32'h01;   // 固定输入设置
    assign Sign_extend={{24{num1[7]}}, num1};    // 符号位扩展
                                
    always @(*) begin
    case(op)
        // 根据op实现不同的ALU功能  
        // 000: 加法 (num1+1)  
        3'b000 : result = Sign_extend + num2;
        // 001: 减法 (num1-1)  
        3'b001 : result = Sign_extend - num2;
        // 010: 按位与  
        3'b010 : result = Sign_extend & num2;
        // 011: 按位或  
        3'b011 : result = Sign_extend | num2;
        // 100: 按位取反 
        3'b100 : result = {{24{~num1[7]}}, ~num1[7], ~num1[6], ~num1[5], ~num1[4], ~num1[3], ~num1[2], ~num1[1], ~num1[0]};
        // 101: 比较大小 
        3'b101 : result = ($signed(Sign_extend) > $signed(num2))? 32'h01 : 32'h0;
       default: result = 32'h0;
    endcase
    end
    
    
endmodule
