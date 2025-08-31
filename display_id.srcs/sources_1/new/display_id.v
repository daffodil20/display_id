`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/08/15 11:10:39
// Design Name: 
// Module Name: display_id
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


module display_216(
    input wire clk,       // 系统时钟，例如50MHz
    input wire rst_n,     // 低电平复位
    output reg [7:0] seg, // 段选 a~g + dp（低电平点亮）
    output reg [2:0] sel  // 位选（低电平有效）
);

    // 显示数据寄存器（固定为 2 1 6）
    reg [3:0] digits[0:2];
    initial begin
        digits[0] = 4'd2; // 第一位
        digits[1] = 4'd1; // 第二位
        digits[2] = 4'd6; // 第三位
    end

    // 扫描控制
    /*reg [15:0] scan_cnt;
    reg [1:0] scan_pos; // 0~2

    // 分频扫描（假设 50MHz → ~1kHz 刷新）
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            scan_cnt <= 0;
            scan_pos <= 0;
        end else begin
            scan_cnt <= scan_cnt + 1; 
            if (scan_cnt >= 16666) begin // 50MHz / 16666 ≈ 3kHz 扫描速度足够快，让人决定3个同时亮
                scan_cnt <= 0;
                scan_pos <= scan_pos + 1; //扫描第几个数字
                if (scan_pos == 3) scan_pos <= 0;
            end
        end
    end*/
    
    // 扫描控制
    reg [15:0] scan_cnt;
    reg scan_clk_en;
    reg [1:0] scan_pos; // 0~2

    // 位选信号（低电平有效）
    always @(*) begin
        case (scan_pos)
            0: sel = 3'b110; // 选中第一位（显示2）
            1: sel = 3'b101; // 选中第二位（显示1）
            2: sel = 3'b011; // 选中第三位（显示6）
            default: sel = 3'b111;
        endcase
    end
   
    // 分频产生扫描使能
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            scan_cnt <= 0;
            scan_clk_en <= 0;
        end else begin
            scan_cnt <= scan_cnt + 1;
            scan_clk_en <= (scan_cnt == 0); // 当计数器回零时，拉高一个周期的使能
        end
    end

    // 扫描位位置更新
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            scan_pos <= 0;
        else if (scan_clk_en)
            scan_pos <= scan_pos + 1;
    end


     // 七段数码管显示 counter
    always @(*) begin
        case (digits[scan_pos]) // 只显示0-9
            4'd0: seg = 8'b000_00011;
            4'd1: seg = 8'b111_10011;
            4'd2: seg = 8'b001_00101;
            4'd3: seg = 8'b000_01011;
            4'd4: seg = 8'b100_11001;
            4'd5: seg = 8'b010_01001;
            4'd6: seg = 8'b010_00001;
            4'd7: seg = 8'b000_11111;
            4'd8: seg = 8'b000_00001;
            4'd9: seg = 8'b000_01001;
            default: seg = 8'b111_11111;
        endcase
    end

endmodule
