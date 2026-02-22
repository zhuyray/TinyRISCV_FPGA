 /*                                                                      
 Copyright 2020 Blue Liang, liangkangnan@163.com
                                                                         
 Licensed under the Apache License, Version 2.0 (the "License");         
 you may not use this file except in compliance with the License.        
 You may obtain a copy of the License at                                 
                                                                         
     http://www.apache.org/licenses/LICENSE-2.0                          
                                                                         
 Unless required by applicable law or agreed to in writing, software    
 distributed under the License is distributed on an "AS IS" BASIS,       
 WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 See the License for the specific language governing permissions and     
 limitations under the License.                                          
 */

`include "../core/defines.v"
`define IOextend  //a7lite IO扩展版选项
// tinyriscv soc椤跺眰妯″潡
module tinyriscv_top_IO(

    input wire clk,
    input wire rst,

    output wire over,         // 娴嬭瘯鏄惁瀹屾垚淇″彿
    output wire succ,         // 娴嬭瘯鏄惁鎴愬姛淇″彿

    output wire halted_ind,  // jtag鏄惁宸茬粡halt浣廋PU淇″彿

    input wire uart_debug_pin, // 涓插彛涓嬭浇浣胯兘寮曡剼

    output wire uart_tx_pin, // UART鍙戦?佸紩鑴?
    input wire uart_rx_pin,  // UART鎺ユ敹寮曡剼
    inout wire[15:0] gpio,    // GPIO寮曡剼

    output wire pwm_out0,  // PWM 寮曡剼
    output wire pwm_out1,  // PWM 寮曡剼
    output wire pwm_out2,  // PWM 寮曡剼
    output wire pwm_out3,  // PWM 寮曡剼

	output wire io_scl,      // IIC SCL寮曡剼
    inout wire io_sda,         // IIC SDA寮曡剼 

    input wire	chip_sel    //core select signal
    );

    wire	clk_core, rst_core, halted_ind_core, uart_debug_pin_core;
	wire	uart_rx_pin_core, uart_tx_pin_core;
	wire   over_core,succ_core;
	wire	[15:0]	gpio_in_core;
	wire	[31:0]	gpio_out_core ,gpio_io_ctrl;
	reg		OEN_inout, IE_inout, DS_inout;

    //PWM output
	wire pwm_out0_core,pwm_out1_core,pwm_out2_core,pwm_out3_core;
    wire chip_sel_core;
    wire io_scl_core;

    // I2C SDA信号添加（类似GPIO控制）
	wire iic_sda_out;     // SDA输出数据（来自核心）
	wire iic_sda_in;      // SDA输入数据（到核心）
	wire iic_sda_ctrl;    // SDA方向控制（来自核心）
	reg  iic_sda_oen, iic_sda_ie, iic_sda_ds;  // SDA控制信号

    // // Input Ports	
PDDW0204CDG 	mclk		(.OEN(1'b1),.I(1'b0),.PAD(clk),				.C(clk_core),				.DS(1'b0),.PE(1'b0),.IE(1'b1));
PDDW0204CDG 	mrst		(.OEN(1'b1),.I(1'b0),.PAD(rst),				.C(rst_core),				.DS(1'b0),.PE(1'b0),.IE(1'b1));
PDDW0204CDG 	muart_d		(.OEN(1'b1),.I(1'b0),.PAD(uart_debug_pin),	.C(uart_debug_pin_core),	.DS(1'b0),.PE(1'b0),.IE(1'b1));
PDDW0204CDG 	muart_rx	(.OEN(1'b1),.I(1'b0),.PAD(uart_rx_pin),		.C(uart_rx_pin_core),		.DS(1'b0),.PE(1'b0),.IE(1'b1));
PDDW0204CDG 	mchip_sel	(.OEN(1'b1),.I(1'b0),.PAD(chip_sel),		.C(chip_sel_core),			.DS(1'b0),.PE(1'b0),.IE(1'b1));

// Output Ports	
PDDW0204CDG 	mover		(.OEN(1'b0),.I(over_core),			.PAD(over),			.C(),.DS(1'b1),.PE(1'b0),.IE(1'b0));
PDDW0204CDG 	msucc		(.OEN(1'b0),.I(succ_core),			.PAD(succ),			.C(),.DS(1'b1),.PE(1'b0),.IE(1'b0));
PDDW0204CDG 	mhalt		(.OEN(1'b0),.I(halted_ind_core),	.PAD(halted_ind),	.C(),.DS(1'b1),.PE(1'b0),.IE(1'b0));
PDDW0204CDG 	muart_tx	(.OEN(1'b0),.I(uart_tx_pin_core),	.PAD(uart_tx_pin),	.C(),.DS(1'b1),.PE(1'b0),.IE(1'b0));
    
    //iic_scl output
PDDW0204CDG 	miic_clk	(.OEN(1'b0),.I(io_scl_core),		.PAD(io_scl),		.C(),.DS(1'b1),.PE(1'b0),.IE(1'b0));

// PWM输出端口
PDDW0204CDG 	mpwm_out0	(.OEN(1'b0),.I(pwm_out0_core), .PAD(pwm_out0), .C(), .DS(1'b1), .PE(1'b0), .IE(1'b0));
PDDW0204CDG 	mpwm_out1	(.OEN(1'b0),.I(pwm_out1_core), .PAD(pwm_out1), .C(), .DS(1'b1), .PE(1'b0), .IE(1'b0));

`ifdef IOextend
PDDW0204CDG 	mpwm_out2	(.OEN(1'b0),.I(!pwm_out2_core), .PAD(pwm_out2), .C(), .DS(1'b1), .PE(1'b0), .IE(1'b0));
`else
PDDW0204CDG 	mpwm_out2	(.OEN(1'b0),.I(pwm_out2_core), .PAD(pwm_out2), .C(), .DS(1'b1), .PE(1'b0), .IE(1'b0));
`endif

PDDW0204CDG 	mpwm_out3	(.OEN(1'b0),.I(pwm_out3_core), .PAD(pwm_out3), .C(), .DS(1'b1), .PE(1'b0), .IE(1'b0));

    // I2C SDA方向控制逻辑
	always@ (*) begin
		case(iic_sda_ctrl)
			1'b0:	begin //输入
					iic_sda_oen = 1;
					iic_sda_ie  = 1;
					iic_sda_ds  = 0;
					end
			1'b1:	begin //输出
					iic_sda_oen = 0;
					iic_sda_ie  = 0;
					iic_sda_ds  = 1;
					end
		endcase
	end

    // I2C SDA实例化
PDDW0204CDG 	miic_sda (
	.OEN(iic_sda_oen), 
	.I(iic_sda_out), 
	.PAD(io_sda), 
	.C(iic_sda_in),
	.DS(iic_sda_ds), 
	.PE(1'b0), 
	.IE(iic_sda_ie)
);

    // InOut Ports	
	// GPIO方向控制逻辑
	always@ (*) begin
	case(gpio_io_ctrl[1:0])
		2'b00:	begin //高阻
				OEN_inout = 1;
				IE_inout  = 0;
				DS_inout  = 1;
				end
		2'b01:	begin //输出
				OEN_inout = 0;
				IE_inout  = 0;
				DS_inout  = 1;
				end
		2'b10:	begin //输入
				OEN_inout = 1;
				IE_inout  = 1;
				DS_inout  = 0;
				end
		2'b11:	begin //无效(高阻)
				OEN_inout = 1;
				IE_inout  = 0;
				DS_inout  = 1;
				end
	endcase
	end

    // GPIO实例化
`ifdef IOextend
PDDW0204CDG 	mgpio0 	(.OEN(OEN_inout), .I(!gpio_out_core[0 ]), .PAD(gpio[0 ]), .C(gpio_in_core[0 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpio1 	(.OEN(OEN_inout), .I(!gpio_out_core[1 ]), .PAD(gpio[1 ]), .C(gpio_in_core[1 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpio2 	(.OEN(OEN_inout), .I(!gpio_out_core[2 ]), .PAD(gpio[2 ]), .C(gpio_in_core[2 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpio3 	(.OEN(OEN_inout), .I(!gpio_out_core[3 ]), .PAD(gpio[3 ]), .C(gpio_in_core[3 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpio4 	(.OEN(OEN_inout), .I(!gpio_out_core[4 ]), .PAD(gpio[4 ]), .C(gpio_in_core[4 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpio5 	(.OEN(OEN_inout), .I(!gpio_out_core[5 ]), .PAD(gpio[5 ]), .C(gpio_in_core[5 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpio6 	(.OEN(OEN_inout), .I(!gpio_out_core[6 ]), .PAD(gpio[6 ]), .C(gpio_in_core[6 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpio7 	(.OEN(OEN_inout), .I(!gpio_out_core[7 ]), .PAD(gpio[7 ]), .C(gpio_in_core[7 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpio8 	(.OEN(OEN_inout), .I(!gpio_out_core[8 ]), .PAD(gpio[8 ]), .C(gpio_in_core[8 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpio9 	(.OEN(OEN_inout), .I(!gpio_out_core[9 ]), .PAD(gpio[9 ]), .C(gpio_in_core[9 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpioA 	(.OEN(OEN_inout), .I(!gpio_out_core[10]), .PAD(gpio[10]), .C(gpio_in_core[10]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpioB 	(.OEN(OEN_inout), .I(!gpio_out_core[11]), .PAD(gpio[11]), .C(gpio_in_core[11]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpioC 	(.OEN(OEN_inout), .I(!gpio_out_core[12]), .PAD(gpio[12]), .C(gpio_in_core[12]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpioD 	(.OEN(OEN_inout), .I(!gpio_out_core[13]), .PAD(gpio[13]), .C(gpio_in_core[13]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpioE 	(.OEN(OEN_inout), .I(!gpio_out_core[14]), .PAD(gpio[14]), .C(gpio_in_core[14]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpioF 	(.OEN(OEN_inout), .I(!gpio_out_core[15]), .PAD(gpio[15]), .C(gpio_in_core[15]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
`else
PDDW0204CDG 	mgpio0 	(.OEN(OEN_inout), .I(gpio_out_core[0 ]), .PAD(gpio[0 ]), .C(gpio_in_core[0 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpio1 	(.OEN(OEN_inout), .I(gpio_out_core[1 ]), .PAD(gpio[1 ]), .C(gpio_in_core[1 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpio2 	(.OEN(OEN_inout), .I(gpio_out_core[2 ]), .PAD(gpio[2 ]), .C(gpio_in_core[2 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpio3 	(.OEN(OEN_inout), .I(gpio_out_core[3 ]), .PAD(gpio[3 ]), .C(gpio_in_core[3 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpio4 	(.OEN(OEN_inout), .I(gpio_out_core[4 ]), .PAD(gpio[4 ]), .C(gpio_in_core[4 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpio5 	(.OEN(OEN_inout), .I(gpio_out_core[5 ]), .PAD(gpio[5 ]), .C(gpio_in_core[5 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpio6 	(.OEN(OEN_inout), .I(gpio_out_core[6 ]), .PAD(gpio[6 ]), .C(gpio_in_core[6 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpio7 	(.OEN(OEN_inout), .I(gpio_out_core[7 ]), .PAD(gpio[7 ]), .C(gpio_in_core[7 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpio8 	(.OEN(OEN_inout), .I(gpio_out_core[8 ]), .PAD(gpio[8 ]), .C(gpio_in_core[8 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpio9 	(.OEN(OEN_inout), .I(gpio_out_core[9 ]), .PAD(gpio[9 ]), .C(gpio_in_core[9 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpioA 	(.OEN(OEN_inout), .I(gpio_out_core[10]), .PAD(gpio[10]), .C(gpio_in_core[10]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpioB 	(.OEN(OEN_inout), .I(gpio_out_core[11]), .PAD(gpio[11]), .C(gpio_in_core[11]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpioC 	(.OEN(OEN_inout), .I(gpio_out_core[12]), .PAD(gpio[12]), .C(gpio_in_core[12]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpioD 	(.OEN(OEN_inout), .I(gpio_out_core[13]), .PAD(gpio[13]), .C(gpio_in_core[13]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpioE 	(.OEN(OEN_inout), .I(gpio_out_core[14]), .PAD(gpio[14]), .C(gpio_in_core[14]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
PDDW0204CDG 	mgpioF 	(.OEN(OEN_inout), .I(gpio_out_core[15]), .PAD(gpio[15]), .C(gpio_in_core[15]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
`endif

tinyriscv_soc_top_joint		tinyriscv_joint(
    .clk(clk_core),
    .rst(rst_core),

    .over(over_core),         // 测试是否完成信号
    .succ(succ_core),         // 测试是否成功信号

    .halted_ind(halted_ind_core),  // jtag是否已经halt住CPU信号

    .uart_debug_pin(uart_debug_pin_core), // 串口下载使能引脚

    .uart_tx_pin(uart_tx_pin_core), // UART发送引脚
    .uart_rx_pin(uart_rx_pin_core),  // UART接收引脚

    .pwm_out0(pwm_out0_core),  // PWM 寮曡剼
    .pwm_out1(pwm_out1_core),  // PWM 寮曡剼
    .pwm_out2(pwm_out2_core),  // PWM 寮曡剼
    .pwm_out3(pwm_out3_core),  // PWM 寮曡剼

    .gpio_io_ctrl(gpio_io_ctrl),    // GPIO引脚控制，每2位控制1个IO的模式，0: 高阻，1：输出，2：输入
    .gpio_out(gpio_out_core),    // GPIO引脚输出数据
    .gpio_in(gpio_in_core),    // GPIO引脚输入数据

    .io_scl(io_scl_core),
    .iic_sda_out(iic_sda_out),     // SDA输出数据（来自核心）
	.iic_sda_in(iic_sda_in),      // SDA输入数据（到核心）
	.iic_sda_ctrl(iic_sda_ctrl),    // SDA方向控制（来自核心）
    
	.chip_sel(chip_sel_core)
);

endmodule
