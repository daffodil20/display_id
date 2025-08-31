`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/08/15 11:42:42
// Design Name: 
// Module Name: tb_display_id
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

module tb_display_216;

    // 仿真信号
    reg clk;
    reg rst_n;
    wire [7:0] seg;
    wire [2:0] sel;

    // 例化被测模块
    display_216 uut (
        .clk(clk),
        .rst_n(rst_n),
        .seg(seg),
        .sel(sel)
    );

    // 产生时钟：周期 20ns（50MHz）
    always #10 clk = ~clk;

    // 初始化
    initial begin
        // 初始化信号
        clk = 0;
        rst_n = 0;

        // 复位保持 100ns
        #100;
        rst_n = 1;

        // 仿真运行一段时间
        #200000; // 100us
        $stop;
    end

    // 在仿真波形中打印扫描状态
    initial begin
        $monitor("time=%0t ns | sel=%b | seg=%b", $time, sel, seg);
    end

endmodule
