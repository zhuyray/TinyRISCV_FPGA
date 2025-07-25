module tinyriscv_top_IO(
    input wire clk,
    input wire rst,

    output wire over,         // 测试是否完成信号
    output wire succ,         // 测试是否成功信号

    output wire halted_ind,  // jtag是否已经halt住CPU信号

    input wire uart_debug_pin, // 串口下载使能引脚

    output wire uart_tx_pin, // UART发送引脚
    input wire uart_rx_pin,  // UART接收引脚
    inout wire[15:0] gpio,    // GPIO引脚

    inout wire io_sda,     //I2C引脚（改为双向）
	output wire io_scl,     //I2C引脚（改为双向）
	
    output wire pwm_out0,       // PWM 输出引脚0
    output wire pwm_out1,       // PWM 输出引脚1
    output wire pwm_out2,       // PWM 输出引脚2
    output wire pwm_out3,        // PWM 输出引脚3

    input wire jtag_TCK,     // JTAG TCK引脚
    input wire jtag_TMS,     // JTAG TMS引脚
    input wire jtag_TDI,     // JTAG TDI引脚
    output wire jtag_TDO,    // JTAG TDO引脚

    input wire spi_miso,     // SPI MISO引脚
    output wire spi_mosi,    // SPI MOSI引脚
    output wire spi_ss,      // SPI SS引脚
    output wire spi_clk,     // SPI CLK引脚
	
	input wire	chip_sel
);
    
    // wire jtag_TCK;     // JTAG TCK引脚
    // wire jtag_TMS;     // JTAG TMS引脚
    // wire jtag_TDI;     // JTAG TDI引脚
    // wire spi_miso;     // SPI MISO引脚
    
// 	wire	clk, rst, over, succ, halted_ind, uart_debug_pin;
// 	wire	uart_rx_pin, uart_tx_pin;
// 	wire	jtag_TCK, jtag_TMS, jtag_TDI, jtag_TDO;
// 	wire	spi_miso, spi_mosi, spi_ss, spi_clk;
// 	wire	[15:0]	gpio_out, gpio_in;
// 	wire	[31:0]	gpio_io_ctrl;
// 	reg		OEN_inout, IE_inout, DS_inout;
	
// 	// I2C SDA信号添加（类似GPIO控制）
// 	wire iic_sda_out;     // SDA输出数据（来自核心）
// 	wire iic_sda_in;      // SDA输入数据（到核心）
// 	wire iic_sda_ctrl;    // SDA方向控制（来自核心）
// 	reg  iic_sda_oen, iic_sda_ie, iic_sda_ds;  // SDA控制信号
// 	// wire iic_scl;
	
// 	//PWM output
// 	wire pwm_out0,pwm_out1,pwm_out2,pwm_out3;

// 	//chipsel
// 	wire chip_sel;

// // Input Ports	
// PDDW0204CDG 	mclk		(.OEN(1'b1),.I(1'b0),.PAD(clk),				.C(clk),				.DS(1'b0),.PE(1'b0),.IE(1'b1));
// PDDW0204CDG 	mrst		(.OEN(1'b1),.I(1'b0),.PAD(rst),				.C(rst),				.DS(1'b0),.PE(1'b0),.IE(1'b1));
// PDDW0204CDG 	muart_d		(.OEN(1'b1),.I(1'b0),.PAD(uart_debug_pin),	.C(uart_debug_pin),	.DS(1'b0),.PE(1'b0),.IE(1'b1));
// PDDW0204CDG 	muart_rx	(.OEN(1'b1),.I(1'b0),.PAD(uart_rx_pin),		.C(uart_rx_pin),		.DS(1'b0),.PE(1'b0),.IE(1'b1));
// PDDW0204CDG 	mjtag_TCK	(.OEN(1'b1),.I(1'b0),.PAD(jtag_TCK),		.C(jtag_TCK),			.DS(1'b0),.PE(1'b0),.IE(1'b1));
// PDDW0204CDG 	mjtag_TMS	(.OEN(1'b1),.I(1'b0),.PAD(jtag_TMS),		.C(jtag_TMS),			.DS(1'b0),.PE(1'b0),.IE(1'b1));
// PDDW0204CDG 	mjtag_TDI	(.OEN(1'b1),.I(1'b0),.PAD(jtag_TDI),		.C(jtag_TDI),			.DS(1'b0),.PE(1'b0),.IE(1'b1));
// PDDW0204CDG 	mspi_miso	(.OEN(1'b1),.I(1'b0),.PAD(spi_miso),		.C(spi_miso),			.DS(1'b0),.PE(1'b0),.IE(1'b1));
// PDDW0204CDG 	mchip_sel	(.OEN(1'b1),.I(1'b0),.PAD(chip_sel),		.C(chip_sel),			.DS(1'b0),.PE(1'b0),.IE(1'b1));

// // Output Ports	
// PDDW0204CDG 	mover		(.OEN(1'b0),.I(over),			.PAD(over),			.C(),.DS(1'b1),.PE(1'b0),.IE(1'b0));
// PDDW0204CDG 	msucc		(.OEN(1'b0),.I(succ),			.PAD(succ),			.C(),.DS(1'b1),.PE(1'b0),.IE(1'b0));
// PDDW0204CDG 	mhalt		(.OEN(1'b0),.I(halted_ind),	.PAD(halted_ind),	.C(),.DS(1'b1),.PE(1'b0),.IE(1'b0));
// PDDW0204CDG 	muart_tx	(.OEN(1'b0),.I(uart_tx_pin),	.PAD(uart_tx_pin),	.C(),.DS(1'b1),.PE(1'b0),.IE(1'b0));
// PDDW0204CDG 	mjtag_TDO	(.OEN(1'b0),.I(jtag_TDO),		.PAD(jtag_TDO),		.C(),.DS(1'b1),.PE(1'b0),.IE(1'b0));
// PDDW0204CDG 	mspi_mosi	(.OEN(1'b0),.I(spi_mosi),		.PAD(spi_mosi),		.C(),.DS(1'b1),.PE(1'b0),.IE(1'b0));
// PDDW0204CDG 	mspi_ss		(.OEN(1'b0),.I(spi_ss),		.PAD(spi_ss),		.C(),.DS(1'b1),.PE(1'b0),.IE(1'b0));
// PDDW0204CDG 	mspi_clk	(.OEN(1'b0),.I(spi_clk),		.PAD(spi_clk),		.C(),.DS(1'b1),.PE(1'b0),.IE(1'b0));

// //iic_scl output
// //PDDW0204CDG 	miic_clk	(.OEN(1'b0),.I(iic_scl),		.PAD(iic_scl),		.C(),.DS(1'b1),.PE(1'b0),.IE(1'b0));

// // PWM输出端口
// PDDW0204CDG 	mpwm_out0	(.OEN(1'b0),.I(pwm_out0), .PAD(pwm_out0), .C(), .DS(1'b1), .PE(1'b0), .IE(1'b0));
// PDDW0204CDG 	mpwm_out1	(.OEN(1'b0),.I(pwm_out1), .PAD(pwm_out1), .C(), .DS(1'b1), .PE(1'b0), .IE(1'b0));
// PDDW0204CDG 	mpwm_out2	(.OEN(1'b0),.I(pwm_out2), .PAD(pwm_out2), .C(), .DS(1'b1), .PE(1'b0), .IE(1'b0));
// PDDW0204CDG 	mpwm_out3	(.OEN(1'b0),.I(pwm_out3), .PAD(pwm_out3), .C(), .DS(1'b1), .PE(1'b0), .IE(1'b0));

// // InOut Ports	
// 	// GPIO方向控制逻辑
// 	always@ (*) begin
// 	case(gpio_io_ctrl[1:0])
// 		2'b00:	begin //高阻
// 				OEN_inout = 1;
// 				IE_inout  = 0;
// 				DS_inout  = 1;
// 				end
// 		2'b01:	begin //输出
// 				OEN_inout = 0;
// 				IE_inout  = 0;
// 				DS_inout  = 1;
// 				end
// 		2'b10:	begin //输入
// 				OEN_inout = 1;
// 				IE_inout  = 1;
// 				DS_inout  = 0;
// 				end
// 		2'b11:	begin //无效(高阻)
// 				OEN_inout = 1;
// 				IE_inout  = 0;
// 				DS_inout  = 1;
// 				end
// 	endcase
// 	end
	
// 	// I2C SDA方向控制逻辑
// 	always@ (*) begin
// 		case(iic_sda_ctrl)
// 			1'b0:	begin //输入
// 					iic_sda_oen = 1;
// 					iic_sda_ie  = 1;
// 					iic_sda_ds  = 0;
// 					end
// 			1'b1:	begin //输出
// 					iic_sda_oen = 0;
// 					iic_sda_ie  = 0;
// 					iic_sda_ds  = 1;
// 					end
// 		endcase
// 	end

// // GPIO实例化
// PDDW0204CDG 	mgpio0 	(.OEN(OEN_inout), .I(gpio_out[0 ]), .PAD(gpio[0 ]), .C(gpio_in[0 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
// PDDW0204CDG 	mgpio1 	(.OEN(OEN_inout), .I(gpio_out[1 ]), .PAD(gpio[1 ]), .C(gpio_in[1 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
// PDDW0204CDG 	mgpio2 	(.OEN(OEN_inout), .I(gpio_out[2 ]), .PAD(gpio[2 ]), .C(gpio_in[2 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
// PDDW0204CDG 	mgpio3 	(.OEN(OEN_inout), .I(gpio_out[3 ]), .PAD(gpio[3 ]), .C(gpio_in[3 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
// PDDW0204CDG 	mgpio4 	(.OEN(OEN_inout), .I(gpio_out[4 ]), .PAD(gpio[4 ]), .C(gpio_in[4 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
// PDDW0204CDG 	mgpio5 	(.OEN(OEN_inout), .I(gpio_out[5 ]), .PAD(gpio[5 ]), .C(gpio_in[5 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
// PDDW0204CDG 	mgpio6 	(.OEN(OEN_inout), .I(gpio_out[6 ]), .PAD(gpio[6 ]), .C(gpio_in[6 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
// PDDW0204CDG 	mgpio7 	(.OEN(OEN_inout), .I(gpio_out[7 ]), .PAD(gpio[7 ]), .C(gpio_in[7 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
// PDDW0204CDG 	mgpio8 	(.OEN(OEN_inout), .I(gpio_out[8 ]), .PAD(gpio[8 ]), .C(gpio_in[8 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
// PDDW0204CDG 	mgpio9 	(.OEN(OEN_inout), .I(gpio_out[9 ]), .PAD(gpio[9 ]), .C(gpio_in[9 ]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
// PDDW0204CDG 	mgpioA 	(.OEN(OEN_inout), .I(gpio_out[10]), .PAD(gpio[10]), .C(gpio_in[10]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
// PDDW0204CDG 	mgpioB 	(.OEN(OEN_inout), .I(gpio_out[11]), .PAD(gpio[11]), .C(gpio_in[11]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
// PDDW0204CDG 	mgpioC 	(.OEN(OEN_inout), .I(gpio_out[12]), .PAD(gpio[12]), .C(gpio_in[12]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
// PDDW0204CDG 	mgpioD 	(.OEN(OEN_inout), .I(gpio_out[13]), .PAD(gpio[13]), .C(gpio_in[13]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
// PDDW0204CDG 	mgpioE 	(.OEN(OEN_inout), .I(gpio_out[14]), .PAD(gpio[14]), .C(gpio_in[14]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));
// PDDW0204CDG 	mgpioF 	(.OEN(OEN_inout), .I(gpio_out[15]), .PAD(gpio[15]), .C(gpio_in[15]),.DS(DS_inout),.PE(1'b0),.IE(IE_inout));

// // I2C SDA实例化
// PDDW0204CDG 	miic_sda (
// 	.OEN(iic_sda_oen), 
// 	.I(iic_sda_out), 
// 	.PAD(io_sda_zb), 
// 	.C(iic_sda_in),
// 	.DS(iic_sda_ds), 
// 	.PE(1'b0), 
// 	.IE(iic_sda_ie)
// );
    //i2c zb
    wire iic_sda_ctrl_zb;
    wire iic_sda_out_zb;

    //i2c wzx
    wire iic_sda_ctrl_wzx;
    wire iic_sda_out_wzx;

    wire iic_sda_in;
    
// assign iic_sda_in = io_sda_zb;
// assign io_sda_zb = iic_sda_ctrl ? iic_sda_out : 1'bz;
assign io_sda  = ((chip_sel && iic_sda_ctrl_wzx)||(!chip_sel && iic_sda_ctrl_zb))? ((chip_sel)?iic_sda_out_wzx:iic_sda_out_zb):1'bz;
assign iic_sda_in = io_sda;
tinyriscv_soc_top_joint		tinyriscv_joint(
    .clk(clk),
    .rst(rst),

    .over(over),         // 测试是否完成信号
    .succ(succ),         // 测试是否成功信号

    .halted_ind(halted_ind),  // jtag是否已经halt住CPU信号

    .uart_debug_pin(uart_debug_pin), // 串口下载使能引脚

    .uart_tx_pin(uart_tx_pin), // UART发送引脚
    .uart_rx_pin(uart_rx_pin),  // UART接收引脚
    // .gpio_io_ctrl(gpio_io_ctrl),    // GPIO引脚控制，每2位控制1个IO的模式，0: 高阻，1：输出，2：输入
    // .gpio_out(gpio_out),    // GPIO引脚输出数据
    // .gpio_in(gpio_in),    // GPIO引脚输入数据
	.gpio_out(gpio), 

    .jtag_TCK(jtag_TCK),     // JTAG TCK引脚
    .jtag_TMS(jtag_TMS),     // JTAG TMS引脚
    .jtag_TDI(jtag_TDI),     // JTAG TDI引脚
    .jtag_TDO(jtag_TDO),    // JTAG TDO引脚

    .spi_miso(spi_miso),     // SPI MISO引脚
    .spi_mosi(spi_mosi),    // SPI MOSI引脚
    .spi_ss(spi_ss),      // SPI SS引脚
    .spi_clk(spi_clk),      // SPI CLK引脚
    
    // I2C信号（补充完整）
    .io_scl(io_scl),     // IIC SCL引脚（输出）
	//.io_sda(io_sda),
	// .io_sda_wzx(io_sda_wzx),
   	.iic_sda_in(iic_sda_in), // SDA输入数据
  	.iic_sda_ctrl_wzx(iic_sda_ctrl_wzx), // SDA方向控制
   	.iic_sda_out_wzx(iic_sda_out_wzx), // SDA输出数据
    .iic_sda_ctrl_zb(iic_sda_ctrl_zb), // SDA方向控制
   	.iic_sda_out_zb(iic_sda_out_zb), // SDA输出数据

    // PWM信号（补充完整）
    .pwm_out0(pwm_out0),       // PWM 输出引脚0
    .pwm_out1(pwm_out1),       // PWM 输出引脚1
    .pwm_out2(pwm_out2),       // PWM 输出引脚2
    .pwm_out3(pwm_out3),        // PWM 输出引脚3

	.chip_sel(chip_sel)
);

endmodule