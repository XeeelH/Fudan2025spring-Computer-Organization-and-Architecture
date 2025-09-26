`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/05/04 14:36:08
// Design Name: 
// Module Name: top_tb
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


module top_tb();

    reg clk;
    reg [4:0] raddr1, raddr2, waddr;
    wire [31:0] rdata1, rdata2, wdata;
    reg we;
    reg [2:0] aluctr;
    reg MemtoReg;
    wire [31:0] result;

    top test (
        .clk(clk),
        .raddr1(raddr1),
        .raddr2(raddr2),
        .we(we),
        .waddr(waddr),
        .aluctr(aluctr),
        .result(result),
        .busA(rdata1),
        .busB(rdata2),
        .busW(wdata),
        .MemtoReg(MemtoReg)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10ns周期
    end

    initial begin
        raddr1 = 0;
        raddr2 = 0;
        waddr = 0;
        we = 0;
        aluctr = 3'b000; // 假设是加法
        MemtoReg = 1;

        #10;

        // ==== 第一次写入：MemtoReg=1，写入常数 32'b1 到 $t1 (reg[9]) ====
        waddr = 5'd9; // $t1
        we = 1;
        #10;
        we = 0;

        // ==== 第二次写入：MemtoReg=1，写入常数 32'b1 到 $t2 (reg[10]) ====
        waddr = 5'd10; // $t2
        we = 1;
        #10;
        we = 0;

        // ==== 再读取这两个寄存器并验证 ====
        raddr1 = 5'd9;  // $t1
        raddr2 = 5'd10; // $t2
        MemtoReg = 0;   // 用 ALU 的结果写入
        aluctr = 3'b000; // 假设 000 是加法

        // 等待 ALU 输出结果
        #10;

        // ==== 第三次写入：MemtoReg=0，写入 ALU 加法结果到 reg[11] ====
        waddr = 5'd11; // reg[11]
        we = 1;
        #10;
        we = 0;
        
                // ==== 指令模拟：add $t1, $t2 ====
        raddr1 = 5'd9;  // $t1
        raddr2 = 5'd10; // $t2
        aluctr = 3'b000; // 加法操作
        MemtoReg = 0;    // ALU result 作为写回数据

        #10; // 等待 ALU 运算结果稳定

        waddr = 5'd9; // 写回 $t1
        we = 1;
        #10;
        we = 0;

        // ==== 仿真结束 ====
        #20;
        $stop;
    end

endmodule

