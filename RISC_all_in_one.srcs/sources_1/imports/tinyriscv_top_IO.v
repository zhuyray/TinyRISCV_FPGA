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

`include "./risc-rtl/core/defines.v"

// tinyriscv socÈ°∂Â±ÇÊ®°Âùó
module tinyriscv_top_IO(

    input wire clk,
    input wire rst,

    output wire over,         // ÊµãËØïÊòØÂê¶ÂÆåÊàê‰ø°Âè∑
    output wire succ,         // ÊµãËØïÊòØÂê¶ÊàêÂäü‰ø°Âè∑

    output wire halted_ind,  // jtagÊòØÂê¶Â∑≤Áªèhalt‰ΩèCPU‰ø°Âè∑

    input wire uart_debug_pin, // ‰∏≤Âè£‰∏ãËΩΩ‰ΩøËÉΩÂºïËÑö

    output wire uart_tx_pin, // UARTÂèëÈ?ÅÂºïËÑ?
    input wire uart_rx_pin,  // UARTÊé•Êî∂ÂºïËÑö
    inout wire[15:0] gpio,    // GPIOÂºïËÑö

    output wire pwm_out0,  // PWM ÂºïËÑö
    output wire pwm_out1,  // PWM ÂºïËÑö
    output wire pwm_out2,  // PWM ÂºïËÑö
    output wire pwm_out3,  // PWM ÂºïËÑö

	output wire io_scl,      // IIC SCLÂºïËÑö
    inout wire io_sda,         // IIC SDAÂºïËÑö
    // inout io_sda_wzx, 

    input wire	chip_sel    //core select signal
    );

    wire	clk_core, rst_core, halted_ind_core, uart_debug_pin_core;
	wire	uart_rx_pin_core, uart_tx_pin_core;
	// wire	jtag_TCK_core, jtag_TMS_core, jtag_TDI_core, jtag_TDO_core;
	// wire	spi_miso_core, spi_mosi_core, spi_ss_core, spi_clk_core;
	wire	[15:0]	gpio_in_core;
	wire	[31:0]	gpio_out_core ,gpio_io_ctrl;
	reg		OEN_inout, IE_inout, DS_inout;
    //core signal
    reg     succ_core,over_core;

    //PWM output
	wire pwm_out0_core,pwm_out1_core,pwm_out2_core,pwm_out3_core;
    wire chip_sel_core;
    wire io_scl_core;

    	// I2C SDA–≈∫≈ÃÌº”£®¿‡À∆GPIOøÿ÷∆£©
	wire iic_sda_out;     // SDA ‰≥ˆ ˝æ›£®¿¥◊‘∫À–ƒ£©
	wire iic_sda_in;      // SDA ‰»Î ˝æ›£®µΩ∫À–ƒ£©
	wire iic_sda_ctrl;    // SDA∑ΩœÚøÿ÷∆£®¿¥◊‘∫À–ƒ£©
	reg  iic_sda_oen, iic_sda_ie, iic_sda_ds;  // SDAøÿ÷∆–≈∫≈
	// wire iic_scl;

    // // Input Ports	
PDDW0204CDG 	mclk		(.OEN(1'b1),.I(1'b0),.PAD(clk),				.C(clk_core),				.DS(1'b0),.PE(1'b0),.IE(1'b1));
PDDW0204CDG 	mrst		(.OEN(1'b1),.I(1'b0),.PAD(rst),				.C(rst_core),				.DS(1'b0),.PE(1'b0),.IE(1'b1));
PDDW0204CDG 	muart_d		(.OEN(1'b1),.I(1'b0),.PAD(uart_debug_pin),	.C(uart_debug_pin_core),	.DS(1'b0),.PE(1'b0),.IE(1'b1));
PDDW0204CDG 	muart_rx	(.OEN(1'b1),.I(1'b0),.PAD(uart_rx_pin),		.C(uart_rx_pin_core),		.DS(1'b0),.PE(1'b0),.IE(1'b1));
// PDDW0204CDG 	mjtag_TCK	(.OEN(1'b1),.I(1'b0),.PAD(jtag_TCK),		.C(jtag_TCK_core),			.DS(1'b0),.PE(1'b0),.IE(1'b1));
// PDDW0204CDG 	mjtag_TMS	(.OEN(1'b1),.I(1'b0),.PAD(jtag_TMS),		.C(jtag_TMS_core),			.DS(1'b0),.PE(1'b0),.IE(1'b1));
// PDDW0204CDG 	mjtag_TDI	(.OEN(1'b1),.I(1'b0),.PAD(jtag_TDI),		.C(jtag_TDI_core),			.DS(1'b0),.PE(1'b0),.IE(1'b1));
// PDDW0204CDG 	mspi_miso	(.OEN(1'b1),.I(1'b0),.PAD(spi_miso),		.C(spi_miso_core),			.DS(1'b0),.PE(1'b0),.IE(1'b1));
PDDW0204CDG 	mchip_sel	(.OEN(1'b1),.I(1'b0),.PAD(chip_sel),		.C(chip_sel_core),			.DS(1'b0),.PE(1'b0),.IE(1'b1));

// Output Ports	
PDDW0204CDG 	mover		(.OEN(1'b0),.I(over_core),			.PAD(over),			.C(),.DS(1'b1),.PE(1'b0),.IE(1'b0));
PDDW0204CDG 	msucc		(.OEN(1'b0),.I(succ_core),			.PAD(succ),			.C(),.DS(1'b1),.PE(1'b0),.IE(1'b0));
PDDW0204CDG 	mhalt		(.OEN(1'b0),.I(halted_ind_core),	.PAD(halted_ind),	.C(),.DS(1'b1),.PE(1'b0),.IE(1'b0));
PDDW0204CDG 	muart_tx	(.OEN(1'b0),.I(uart_tx_pin_core),	.PAD(uart_tx_pin),	.C(),.DS(1'b1),.PE(1'b0),.IE(1'b0));
// PDDW0204CDG 	mjtag_TDO	(.OEN(1'b0),.I(jtag_TDO_core),		.PAD(jtag_TDO),		.C(),.DS(1'b1),.PE(1'b0),.IE(1'b0));
// PDDW0204CDG 	mspi_mosi	(.OEN(1'b0),.I(spi_mosi_core),		.PAD(spi_mosi),		.C(),.DS(1'b1),.PE(1'b0),.IE(1'b0));
// PDDW0204CDG 	mspi_ss		(.OEN(1'b0),.I(spi_ss_core),		.PAD(spi_ss),		.C(),.DS(1'b1),.PE(1'b0),.IE(1'b0));
// PDDW0204CDG 	mspi_clk	(.OEN(1'b0),.I(spi_clk_core),		.PAD(spi_clk),		.C(),.DS(1'b1),.PE(1'b0),.IE(1'b0));
    
    //iic_scl output
PDDW0204CDG 	miic_clk	(.OEN(1'b0),.I(io_scl_core),		.PAD(io_scl),		.C(),.DS(1'b1),.PE(1'b0),.IE(1'b0));

// PWM ‰≥ˆ∂Àø⁄
PDDW0204CDG 	mpwm_out0	(.OEN(1'b0),.I(pwm_out0_core), .PAD(pwm_out0), .C(), .DS(1'b1), .PE(1'b0), .IE(1'b0));
PDDW0204CDG 	mpwm_out1	(.OEN(1'b0),.I(pwm_out1_core), .PAD(pwm_out1), .C(), .DS(1'b1), .PE(1'b0), .IE(1'b0));
PDDW0204CDG 	mpwm_out2	(.OEN(1'b0),.I(pwm_out2_core), .PAD(pwm_out2), .C(), .DS(1'b1), .PE(1'b0), .IE(1'b0));
PDDW0204CDG 	mpwm_out3	(.OEN(1'b0),.I(pwm_out3_core), .PAD(pwm_out3), .C(), .DS(1'b1), .PE(1'b0), .IE(1'b0));
    // core 1 interface
    wire[`MemAddrBus] m0_addr_i_wzx;
    wire[`MemBus] m0_data_i_wzx;
    wire[`MemBus] m0_data_o_wzx;
    wire m0_req_i_wzx;
    wire m0_we_i_wzx;
    wire[`MemAddrBus] m1_addr_i_wzx;
    wire[`MemBus] m1_data_o_wzx;
    wire[`RegBus] jtag_reg_data_i_wzx;

    // core 0 interface
    wire[`MemAddrBus] m0_addr_i_zb;
    wire[`MemBus] m0_data_i_zb;
    wire[`MemBus] m0_data_o_zb;
    wire m0_req_i_zb;
    wire m0_we_i_zb;
    wire[`MemAddrBus] m1_addr_i_zb;
    wire[`MemBus] m1_data_o_zb;
    wire[`RegBus] jtag_reg_data_i_zb;

    // master 0 interface
    wire[`MemAddrBus] m0_addr_i;
    wire[`MemBus] m0_data_i;
    wire[`MemBus] m0_data_o;
    wire m0_req_i;
    wire m0_we_i;

    // master 1 interface
    wire[`MemAddrBus] m1_addr_i;
    wire[`MemBus] m1_data_i;
    wire[`MemBus] m1_data_o;
    wire m1_req_i;
    wire m1_we_i;

    // master 2 interface
    wire[`MemAddrBus] m2_addr_i;
    wire[`MemBus] m2_data_i;
    wire[`MemBus] m2_data_o;
    wire m2_req_i;
    wire m2_we_i;

    // master 3 interface
    wire[`MemAddrBus] m3_addr_i;
    wire[`MemBus] m3_data_i;
    wire[`MemBus] m3_data_o;
    wire m3_req_i;
    wire m3_we_i;

    // slave 0 interface
    wire[`MemAddrBus] s0_addr_o;
    wire[`MemBus] s0_data_o;
    wire[`MemBus] s0_data_i;
    wire s0_we_o;

    // slave 1 interface
    wire[`MemAddrBus] s1_addr_o;
    wire[`MemBus] s1_data_o;
    wire[`MemBus] s1_data_i;
    wire s1_we_o;

    // slave 2 interface
    wire[`MemAddrBus] s2_addr_o;
    wire[`MemBus] s2_data_o;
    wire[`MemBus] s2_data_i;
    wire s2_we_o;

    // slave 3 interface
    wire[`MemAddrBus] s3_addr_o;
    wire[`MemBus] s3_data_o;
    wire[`MemBus] s3_data_i;
    wire s3_we_o;

    // slave 4 interface
    wire[`MemAddrBus] s4_addr_o;
    wire[`MemBus] s4_data_o;
    wire[`MemBus] s4_data_i;
    wire s4_we_o;

    // slave 5 interface
    wire[`MemAddrBus] s5_addr_o;
    wire[`MemBus] s5_data_o;
    wire[`MemBus] s5_data_i;
    wire s5_we_o;

    // slave 6 interface
    wire[`MemAddrBus] s6_addr_o;
    wire[`MemBus] s6_data_o;
    wire[`MemBus] s6_data_i;
    wire s6_we_o;

    // slave 7 interface
    wire[`MemAddrBus] s7_addr_o;
    wire[`MemBus] s7_data_o;
    wire[`MemBus] s7_data_i;
    wire s7_we_o;


    // rib
    wire rib_hold_flag_o;

    // jtag
    wire jtag_halt_req_o;
    wire jtag_reset_req_o;
    wire[`RegAddrBus] jtag_reg_addr_o;
    wire[`RegBus] jtag_reg_data_o;
    wire jtag_reg_we_o;
    wire[`RegBus] jtag_reg_data_i;

    // tinyriscv
    wire[`INT_BUS] int_flag;

    // timer0
    wire timer0_int;

    // // gpio
    // wire[15:0] io_in;
    // wire[31:0] gpio_ctrl;
    // wire[31:0] gpio_data;

    // i2c
    wire iic_sda_in_zb;
    wire iic_sda_ctrl_zb;
    wire iic_sda_out_zb;

    // i2c wzx
    wire iic_sda_in_wzx;
    wire iic_sda_ctrl_wzx;
    wire iic_sda_out_wzx;

    assign int_flag = {7'h0, timer0_int};

    // ‰ΩéÁîµÂπ≥ÁÇπ‰∫ÆLED
    // ‰ΩéÁîµÂπ≥Ë°®Á§∫Â∑≤Áªèhalt‰ΩèCPU
    assign halted_ind_core = ~jtag_halt_req_o;


    wire[`RegBus] reg26_zb,reg27_zb;
    wire[`RegBus] reg26_wzx,reg27_wzx;

    always @ (posedge clk) begin
        if (rst_core == `RstEnable) begin
            over_core <= 1'b1;
            succ_core <= 1'b1;
        end else begin
            if(chip_sel_core==1'b0) begin
                over_core <= ~reg26_zb;  // when = 1, run over_core
                succ_core <= ~reg27_zb;  // when = 1, run succ_core, otherwise fail
            end
            else begin
            over_core <= ~reg26_wzx;  // when = 1, run over_core
            succ_core <= ~reg27_wzx;  // when = 1, run succ_core, otherwise fail
            end
        end
    end

    // s7 selected wire
    assign m0_addr_i=(chip_sel_core)?(m0_addr_i_wzx):(m0_addr_i_zb);
    assign m0_data_i=(chip_sel_core)?(m0_data_i_wzx):(m0_data_i_zb);
    assign m0_req_i=(chip_sel_core)?(m0_req_i_wzx):(m0_req_i_zb);
    assign m0_we_i=(chip_sel_core)?(m0_we_i_wzx):(m0_we_i_zb);
    assign m1_addr_i=(chip_sel_core)?(m1_addr_i_wzx):(m1_addr_i_zb);
    assign jtag_reg_data_i=(chip_sel_core)?(jtag_reg_data_i_wzx):(jtag_reg_data_i_zb);
    assign m0_data_o_wzx=m0_data_o;
    assign m0_data_o_zb=m0_data_o;
    assign m1_data_o_wzx=m1_data_o;
    assign m1_data_o_zb=m1_data_o;


    // tinyriscvÂ§ÑÁêÜÂô®Ê†∏Ê®°Âùó‰æãÂåñ
    tinyriscv_zb u_tinyriscv_zb(
        .clk(clk_core),
        .rst(rst_core),
        .rib_ex_addr_o(m0_addr_i_zb),
        .rib_ex_data_i(m0_data_o_zb),
        .rib_ex_data_o(m0_data_i_zb),
        .rib_ex_req_o(m0_req_i_zb),
        .rib_ex_we_o(m0_we_i_zb),

        .rib_pc_addr_o(m1_addr_i_zb),
        .rib_pc_data_i(m1_data_o_zb),

        .jtag_reg_addr_i(jtag_reg_addr_o),
        .jtag_reg_data_i(jtag_reg_data_o),
        .jtag_reg_we_i(jtag_reg_we_o),
        .jtag_reg_data_o(jtag_reg_data_i_zb),

        .rib_hold_flag_i(rib_hold_flag_o),
        .jtag_halt_flag_i(jtag_halt_req_o),
        .jtag_reset_flag_i(jtag_reset_req_o),

        .int_i(int_flag),
        .reg26_zb(reg26_zb),
        .reg27_zb(reg27_zb)
    );

    // tinyriscvÂ§ÑÁêÜÂô®Ê†∏Ê®°Âùó‰æãÂåñ wzx
    tinyriscv u_tinyriscv(
        .clk(clk_core),
        .rst(rst_core),
        .rib_ex_addr_o(m0_addr_i_wzx),  //ËØª„?ÅÂÜôÂ§ñËÆæÁöÑÂú∞Âù?
        .rib_ex_data_i(m0_data_o_wzx),
        .rib_ex_data_o(m0_data_i_wzx),
        .rib_ex_req_o(m0_req_i_wzx),
        .rib_ex_we_o(m0_we_i_wzx),

        .rib_pc_addr_o(m1_addr_i_wzx),  //ÂèñÊåáÂú∞ÂùÄ
        .rib_pc_data_i(m1_data_o_wzx),

        .jtag_reg_addr_i(jtag_reg_addr_o),
        .jtag_reg_data_i(jtag_reg_data_o),
        .jtag_reg_we_i(jtag_reg_we_o),
        .jtag_reg_data_o(jtag_reg_data_i_wzx),

        .rib_hold_flag_i(rib_hold_flag_o),
        .jtag_halt_flag_i(jtag_halt_req_o),
        .jtag_reset_flag_i(jtag_reset_req_o),

        .int_i(int_flag),
        .reg26_wzx(reg26_wzx),
        .reg27_wzx(reg27_wzx)
    );

    // romÊ®°Âùó‰æãÂåñ
    rom u_rom(
        .clk(clk_core),
        .rst(rst_core),
        .we_i(s0_we_o),
        .addr_i(s0_addr_o),
        .data_i(s0_data_o),
        .data_o(s0_data_i)
    );

    // ramÊ®°Âùó‰æãÂåñ
    ram u_ram(
        .clk(clk_core),
        .rst(rst_core),
        .we_i(s1_we_o),
        .addr_i(s1_addr_o),
        .data_i(s1_data_o),
        .data_o(s1_data_i)
    );

    // timerÊ®°Âùó‰æãÂåñ
    timer timer_0(
        .clk(clk_core),
        .rst(rst_core),
        .data_i(s2_data_o),
        .addr_i(s2_addr_o),
        .we_i(s2_we_o),
        .data_o(s2_data_i),
        .int_sig_o(timer0_int)
    );

    wire[`MemBus] s3_data_i_wzx,s3_data_i_zb;
    wire uart_tx_pin_wzx , uart_tx_pin_zb;
    wire uart_rx_pin_core_wzx , uart_rx_pin_core_zb;
    assign  uart_rx_pin_core_wzx = uart_rx_pin_core ;
    assign  uart_rx_pin_core_zb = uart_rx_pin_core ;

    assign  s3_data_i = chip_sel_core ? s3_data_i_wzx : s3_data_i_zb;
    assign  uart_tx_pin_core = chip_sel_core ? uart_tx_pin_wzx : uart_tx_pin_zb;

    // uartÊ®°Âùó‰æãÂåñ
    uart_zb uart_0(
        .clk(clk_core),
        .rst(rst_core),
        .we_i(s3_we_o),
        .addr_i(s3_addr_o),
        .data_i(s3_data_o),
        .data_o(s3_data_i_zb),
        .tx_pin(uart_tx_pin_zb),
        .rx_pin(uart_rx_pin_core_zb)
    );


    uart uart_1(
        .clk(clk_core),
        .rst(rst_core),
        .we_i(s3_we_o),
        .addr_i(s3_addr_o),
        .data_i(s3_data_o),
        .data_o(s3_data_i_wzx),
        .tx_pin(uart_tx_pin_wzx),
        .rx_pin(uart_rx_pin_core_wzx)
    );

    wire[`MemBus] s7_data_i_zb,s7_data_i_wzx;
    wire io_scl_zb;
    wire io_scl_wzx;
    assign  io_scl_core = chip_sel_core ? io_scl_wzx : io_scl_zb;
    // assign  io_sda = io_sda_zb;
    assign  s7_data_i = chip_sel_core ? s7_data_i_wzx : s7_data_i_zb;

    //assign io_sda  = (chip_sel_core)? ((iic_sda_ctrl_wzx)? iic_sda_out_wzx: 1'bz):((iic_sda_ctrl_zb)? iic_sda_out_zb: 1'bz);
    //assign io_sda  = ((chip_sel_core && iic_sda_ctrl_wzx)||(!chip_sel_core && iic_sda_ctrl_zb))? ((chip_sel_core)?iic_sda_out_wzx:iic_sda_out_zb):1'bz;
    assign iic_sda_in_zb = iic_sda_in;
    //assign io_sda_wzx  = (iic_sda_ctrl_wzx)? iic_sda_out_wzx: 1'bz;
    assign iic_sda_in_wzx = iic_sda_in;

    // I2C SDA∑ΩœÚøÿ÷∆¬ﬂº≠

    assign iic_sda_ctrl = (chip_sel_core && iic_sda_ctrl_wzx)||(!chip_sel_core && iic_sda_ctrl_zb);
	always@ (*) begin
		case(iic_sda_ctrl)
			1'b0:	begin // ‰»Î
					iic_sda_oen = 1;
					iic_sda_ie  = 1;
					iic_sda_ds  = 0;
					end
			1'b1:	begin // ‰≥ˆ
					iic_sda_oen = 0;
					iic_sda_ie  = 0;
					iic_sda_ds  = 1;
					end
		endcase
	end

    // I2C SDA µ¿˝ªØ
    assign iic_sda_out = (chip_sel_core)?iic_sda_out_wzx:iic_sda_out_zb;
PDDW0204CDG 	miic_sda (
	.OEN(iic_sda_oen), 
	.I(iic_sda_out), 
	.PAD(io_sda), 
	.C(iic_sda_in),
	.DS(iic_sda_ds), 
	.PE(1'b0), 
	.IE(iic_sda_ie)
);

    // IICÊ®°Âùó‰æãÂåñ
    IIC iic_0
    (
        .clk(clk_core),
        .rst(rst_core),
        .we_i(s7_we_o),
        .addr_i(s7_addr_o),
        .data_i(s7_data_o),
        .data_o(s7_data_i_zb),
        .i2c_sda_o(iic_sda_out_zb),
        .i2c_sda_t(iic_sda_ctrl_zb),
        .iic_sda_in(iic_sda_in_zb),
        .i2c_scl(io_scl_zb)
    );


    i2c_read_lm75 iic_1(
        .sys_clk(clk_core),
        .rst_n(rst_core),
        .we_i(s7_we_o),
        .addr_i(s7_addr_o),
        .data_i(s7_data_o),
        .data_o(s7_data_i_wzx),
        .sda_r(iic_sda_out_wzx),
        .sda_link(iic_sda_ctrl_wzx),
        .iic_sda_in(iic_sda_in_wzx),
        .scl(io_scl_wzx)
    );
    PWM pwm_0
    (
        .clk(clk_core),
        .rst(rst_core),
        .we_i(s6_we_o),
        .addr_i(s6_addr_o),
        .data_i(s6_data_o),
        .data_o(s6_data_i),
        .PWM_0_o(pwm_out0_core),
        .PWM_1_o(pwm_out1_core),
        .PWM_2_o(pwm_out2_core),
        .PWM_3_o(pwm_out3_core)
    );


    // InOut Ports	
	// GPIO∑ΩœÚøÿ÷∆¬ﬂº≠
	always@ (*) begin
	case(gpio_io_ctrl[1:0])
		2'b00:	begin //∏ﬂ◊Ë
				OEN_inout = 1;
				IE_inout  = 0;
				DS_inout  = 1;
				end
		2'b01:	begin // ‰≥ˆ
				OEN_inout = 0;
				IE_inout  = 0;
				DS_inout  = 1;
				end
		2'b10:	begin // ‰»Î
				OEN_inout = 1;
				IE_inout  = 1;
				DS_inout  = 0;
				end
		2'b11:	begin //Œﬁ–ß(∏ﬂ◊Ë)
				OEN_inout = 1;
				IE_inout  = 0;
				DS_inout  = 1;
				end
	endcase
	end

    // GPIO µ¿˝ªØ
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

    // gpioÊ®°Âùó‰æãÂåñ
    gpio gpio_0(
        .clk(clk_core),
        .rst(rst_core),
        .we_i(s4_we_o),
        .addr_i(s4_addr_o),
        .data_i(s4_data_o),
        .data_o(s4_data_i),
        .io_pin_i(gpio_in_core),
        .reg_ctrl(gpio_io_ctrl),
        .reg_data(gpio_out_core)
    );

    assign s5_data_i = 32'h0000;
    // // spiÊ®°Âùó‰æãÂåñ
    // spi spi_0(
    //     .clk(clk),
    //     .rst(rst),
    //     .data_i(s5_data_o),
    //     .addr_i(s5_addr_o),
    //     .we_i(s5_we_o),
    //     .data_o(s5_data_i),
    //     .spi_mosi(spi_mosi_core),
    //     .spi_miso(spi_miso_core),
    //     .spi_ss(spi_ss_core),
    //     .spi_clk(spi_clk_core)
    // );

    // ribÊ®°Âùó‰æãÂåñ
    rib_zb u_rib(
        .clk(clk_core),
        .rst(rst_core),

        // master 0 interface
        .m0_addr_i(m0_addr_i),
        .m0_data_i(m0_data_i),
        .m0_data_o(m0_data_o),
        .m0_req_i(m0_req_i),
        .m0_we_i(m0_we_i),

        // master 1 interface
        .m1_addr_i(m1_addr_i),
        .m1_data_i(`ZeroWord),
        .m1_data_o(m1_data_o),
        .m1_req_i(`RIB_REQ),
        .m1_we_i(`WriteDisable),

        // master 2 interface
        .m2_addr_i(m2_addr_i),
        .m2_data_i(m2_data_i),
        .m2_data_o(m2_data_o),
        .m2_req_i(m2_req_i),
        .m2_we_i(m2_we_i),

        // master 3 interface
        .m3_addr_i(m3_addr_i),
        .m3_data_i(m3_data_i),
        .m3_data_o(m3_data_o),
        .m3_req_i(m3_req_i),
        .m3_we_i(m3_we_i),

        // slave 0 interface
        .s0_addr_o(s0_addr_o),
        .s0_data_o(s0_data_o),
        .s0_data_i(s0_data_i),
        .s0_we_o(s0_we_o),

        // slave 1 interface
        .s1_addr_o(s1_addr_o),
        .s1_data_o(s1_data_o),
        .s1_data_i(s1_data_i),
        .s1_we_o(s1_we_o),

        // slave 2 interface
        .s2_addr_o(s2_addr_o),
        .s2_data_o(s2_data_o),
        .s2_data_i(s2_data_i),
        .s2_we_o(s2_we_o),

        // slave 3 interface
        .s3_addr_o(s3_addr_o),
        .s3_data_o(s3_data_o),
        .s3_data_i(s3_data_i),
        .s3_we_o(s3_we_o),

        // slave 4 interface
        .s4_addr_o(s4_addr_o),
        .s4_data_o(s4_data_o),
        .s4_data_i(s4_data_i),
        .s4_we_o(s4_we_o),

        // slave 5 interface
        .s5_addr_o(s5_addr_o),
        .s5_data_o(s5_data_o),
        .s5_data_i(s5_data_i),
        .s5_we_o(s5_we_o),

        // slave 6 interface
        .s6_addr_o(s6_addr_o),
        .s6_data_o(s6_data_o),
        .s6_data_i(s6_data_i),
        .s6_we_o(s6_we_o),
        
        // slave 7 interface
        .s7_addr_o(s7_addr_o),
        .s7_data_o(s7_data_o),
        .s7_data_i(s7_data_i),
        .s7_we_o(s7_we_o),

        .hold_flag_o(rib_hold_flag_o)
    );

    // ‰∏≤Âè£‰∏ãËΩΩÊ®°Âùó‰æãÂåñ
    uart_debug u_uart_debug(
        .clk(clk_core),
        .rst(rst_core),
        .debug_en_i(uart_debug_pin_core),
        .req_o(m3_req_i),
        .mem_we_o(m3_we_i),
        .mem_addr_o(m3_addr_i),
        .mem_wdata_o(m3_data_i),
        .mem_rdata_i(m3_data_o)
    );

    assign jtag_reg_we_o=1'b0;
    assign jtag_reg_addr_o=5'b00000;
    assign jtag_reg_data_o=32'h0000;
    assign m2_we_i=1'b0;
    assign m2_addr_i=32'h0000;
    assign m2_data_o=32'h0000;
    assign m2_req_i=1'b0;
    assign jtag_halt_req_o=1'b0;
    assign jtag_reset_req_o=1'b0;
    // // jtagÊ®°Âùó‰æãÂåñ
    // jtag_top #(
    //     .DMI_ADDR_BITS(6),
    //     .DMI_DATA_BITS(32),
    //     .DMI_OP_BITS(2)
    // ) u_jtag_top(
    //     .clk(clk_core),
    //     .jtag_rst_n(rst),
    //     .jtag_pin_TCK(jtag_TCK_core),
    //     .jtag_pin_TMS(jtag_TMS_core),
    //     .jtag_pin_TDI(jtag_TDI_core),
    //     .jtag_pin_TDO(jtag_TDO_core),
    //     .reg_we_o(jtag_reg_we_o),
    //     .reg_addr_o(jtag_reg_addr_o),
    //     .reg_wdata_o(jtag_reg_data_o),
    //     .reg_rdata_i(jtag_reg_data_i),
    //     .mem_we_o(m2_we_i),
    //     .mem_addr_o(m2_addr_i),
    //     .mem_wdata_o(m2_data_i),
    //     .mem_rdata_i(m2_data_o),
    //     .op_req_o(m2_req_i),
    //     .halt_req_o(jtag_halt_req_o),
    //     .reset_req_o(jtag_reset_req_o)
    // );

endmodule
