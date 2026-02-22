module toggle_switch (
    input  wire clk,       // 时钟信号
    input  wire rst,       // 复位信号
    input  wire button_in, // 按钮输入
    output reg  switch_out // 切换输出
);

// 按钮消抖逻辑
reg [15:0] debounce_cnt;
reg button_reg;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        debounce_cnt <= 0;
        button_reg <= 0;
    end else begin
        if (button_in != button_reg) begin
            debounce_cnt <= debounce_cnt + 1;
            if (&debounce_cnt) begin // 计数满（消抖完成）
                button_reg <= button_in;
            end
        end else begin
            debounce_cnt <= 0;
        end
    end
end

// 上升沿检测
wire button_posedge;
reg button_reg_dly;
assign button_posedge = (~button_reg_dly) & button_reg;

always @(posedge clk) button_reg_dly <= button_reg;

// 切换逻辑
always @(posedge clk or posedge rst) begin
    if (rst) begin
        switch_out <= 1'b0; // 复位时输出0
    end else if (button_posedge) begin
        switch_out <= ~switch_out; // 按键按下时切换状态
    end
end

endmodule