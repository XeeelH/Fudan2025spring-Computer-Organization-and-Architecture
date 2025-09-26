# 计算机组成原理实验报告

## 基本信息
- 实验名称：Lab1-4
- 姓名：何雅岚
- 学号：23307130480

## 一、实验目的
1. 通过设计一个简单的算术逻辑单元（ALU），熟悉数字逻辑电路的基本设计方法
2. 掌握Verilog语言的描述方式，以及理解时序逻辑电路的工作原理
3. 加深对常见算术和逻辑运算的理解，
4. 培养逻辑思维能力和硬件描述语言编程能力。


## 二、实验内容
设计一个基于Verilog语言的ALU模块，能够实现以下8种基本运算，并在时钟信号的上升沿完成运算操作：加法、减法、乘法、与运算、或运算、异或运算、非运算、右移运算

## 三、实验要求
1. 使用Verilog语言编写ALU模块代码，模块名为ALU_Seq。
2. 模块的输入输出接口如下：
- 输入：clk：时钟信号，上升沿触发运算;a：32位输入操作数A;b：32位输入操作数B;op：3位操作码，用于选择运算类型。
- 输出：result：32位运算结果,cout：进位/溢出标志。
3. 在时钟信号的上升沿，根据操作码op的值，对输入的操作数a和b进行相应的运算，并将结果输出到result和cout。
4. 对于加法和减法运算，需要正确处理进位和借位，并将进位/借位输出到cout。
5. 对于乘法运算，仅保留低32位结果输出到result，cout始终为0。
6. 对于逻辑运算（与、或、异或、非）和移位运算，cout始终为0。
7. 在仿真文件中进行下述样例测试
```
5 + 3 = 8，cout=0，
FFFFFFFF + 1 = 0，cout=1，
5 - 3 = 2，cout=0，
3 - 5 = FFFFFFFE，cout=1,
5 * 3 = 15，cout=0,
5 & 3 = 1，cout=0,
5 | 3 = 7，cout=0,
5 ^ 3 = 6，cout=0,
~5 = FFFFFFFA，cout=0,
5 >> 1 = 2，cout=0.
```
## 四、实验结果
模块代码
```verilog
`timescale 1ns / 1ps

module ALU_Seq(
    input  clk,
    input  [31:0] A,
    input  [31:0] B,
    input  [2:0] op,
    output  reg [31:0] result,
    output  reg       cout 
    );
    
    reg [32:0] temp;
    
    parameter add = 3'b000, sub = 3'b001, mul = 3'b010, and_op = 3'b011, or_op = 3'b100, 
               xor_op = 3'b101, not_op = 3'b110, Rshift = 3'b111; 
    
    always @(posedge clk)
    begin
        cout = 0;
        case (op)
            add : begin
                temp = A + B;
                result = temp[31:0];
                cout = temp[32];
                end
            sub : begin
                temp = A - B;
                result = temp[31:0];
                cout = temp[32];
                end
            mul : begin
                temp = A * B;
                result = temp[31:0];
                end
            and_op : begin
                result = A & B;
                end
            or_op : begin
                result = A | B;
                end
            xor_op : begin
                result = A ^ B;
                end
            not_op : begin
                result = ~A;
                end
            Rshift : begin
                result = A >> B;
                end
        endcase
    end
endmodule

```
测试代码:
```verilog
`timescale 1ns / 1ps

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
        $display("开始 ALU 测试...");  
        a = 0; b = 0; op = 3'b000;
        #10;
        // 测试 1:  5 + 3 = 8，cout=0
        a = 32'b101; b = 32'b11;
        #10;
        
        // 测试 2:  FFFFFFFF + 1 = 0，cout=1
        a = 32'hFFFFFFFF; b = 32'b1; 
        #10;
        
        // 测试 3:  5 - 3 = 2，cout=0
        a = 32'b101; b = 32'b11; op = 3'b001;
        #10;
        
        // 测试 4:  3 - 5 = FFFFFFFE，cout=1
        a = 32'b11; b = 32'b101; 
        #10;

        // 测试 5:  5 * 3 = 15，cout=0
        a = 32'b101; b = 32'b11; op = 3'b010;
        #10;
        
        // 测试 6:  5 & 3 = 1，cout=0
       op = 3'b011;
        #10;
        
        // 测试 7:  5 | 3 = 7，cout=0
       op = 3'b100;
        #10;
        
        // 测试 8:  5 ^ 3 = 6，cout=0
        op = 3'b101;
        #10;
        
        // 测试 9:  ~5 = FFFFFFFA，cout=0
       op = 3'b110;
        #10;
        
        // 测试 10:  5 >> 1 = 2，cout=0
        b = 32'b1; op = 3'b111;
        #10;
        
        $display("测试完成！");
        $stop; // 结束仿真
    end
endmodule
```
仿真波形图:
![](波形图.png)
## 五、实验思考
### 1. 遇到的问题及解决方法
1. 问题描述：仿真结果中result全为xxxxx
   解决方法：根据报错信息的指导，我检查了elaborate.log文件里的信息，发现是因为我在仿真文件里没有模拟时钟信号clk，进而导致错误。于是对仿真代码做出改进，添加时钟信号clk，初始为0，设定每隔5个时间单位翻转一次。


2. 问题描述：测试FFFFFFFF+1时发现读入FF
   解决方法：检查代码发现，我错误地认为```8'hFFFFFFFF```是指 8*4 bits,但实际上8就是bit数，所以修改代码为```32'hFFFFFFFF```.

### 2. 实验心得
经过这次实验，我对于verilog语法更加熟悉，尤其是对如何编写含有时钟信号的仿真代码更加了解，且对于如何处理vivado的报错也更加熟悉。



## 六、实验评价
### 1. 自我评价

- 实验完成度：□***优秀*** □良好 □一般 □待提高
- 掌握程度：□***很好*** □较好 □一般 □需要加强

### 2. 实验反馈
1. 实验内容难度：□偏难 □***适中*** □偏易
3. 实验时间安排：□***充足*** □适中 □紧张

