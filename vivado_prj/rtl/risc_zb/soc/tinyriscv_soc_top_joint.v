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

// tinyriscv socé¡¶å±‚æ¨¡å—
module tinyriscv_soc_top_joint(

    input wire clk,
    input wire rst,

    output reg over,         // æµ‹è¯•æ˜¯å¦å®Œæˆä¿¡å·
    output reg succ,         // æµ‹è¯•æ˜¯å¦æˆåŠŸä¿¡å·

    output wire halted_ind,  // jtagæ˜¯å¦å·²ç»haltä½CPUä¿¡å·

    input wire uart_debug_pin, // ä¸²å£ä¸‹è½½ä½¿èƒ½å¼•è„š

    output wire uart_tx_pin, // UARTå‘é?å¼•è„?
    input wire uart_rx_pin,  // UARTæ¥æ”¶å¼•è„š

    output wire pwm_out0,  // PWM å¼•è„š
    output wire pwm_out1,  // PWM å¼•è„š
    output wire pwm_out2,  // PWM å¼•è„š
    output wire pwm_out3,  // PWM å¼•è„š

    input  wire	[15:0]	gpio_in,
	output wire	[31:0]	gpio_out,
    output wire [31:0]  gpio_io_ctrl,

    output wire io_scl,      // IIC SCLå¼•è„š
    output    wire iic_sda_out,     // SDAÊä³öÊı¾İ£¨À´×ÔºËĞÄ£©
	input    wire iic_sda_in,      // SDAÊäÈëÊı¾İ£¨µ½ºËĞÄ£©
	output    wire iic_sda_ctrl,    // SDA·½Ïò¿ØÖÆ£¨À´×ÔºËĞÄ£©

    input wire	chip_sel    //core select signal
    );
    // I2C SDAĞÅºÅÌí¼Ó£¨ÀàËÆGPIO¿ØÖÆ£©
	

    // core 1 interface
    wire[`MemAddrBus] m0_addr_i_wzx;
    wire[`MemBus] m0_data_i_wzx;
    wire[`MemBus] m0_data_o_wzx;
    wire m0_req_i_wzx;
    wire m0_we_i_wzx;
    wire[`MemAddrBus] m1_addr_i_wzx;
    wire[`MemBus] m1_data_o_wzx;
    // wire[`RegBus] jtag_reg_data_i_wzx;

    // core 0 interface
    wire[`MemAddrBus] m0_addr_i_zb;
    wire[`MemBus] m0_data_i_zb;
    wire[`MemBus] m0_data_o_zb;
    wire m0_req_i_zb;
    wire m0_we_i_zb;
    wire[`MemAddrBus] m1_addr_i_zb;
    wire[`MemBus] m1_data_o_zb;
    // wire[`RegBus] jtag_reg_data_i_zb;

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

    // // master 2 interface
    // wire[`MemAddrBus] m2_addr_i;
    // wire[`MemBus] m2_data_i;
    // wire[`MemBus] m2_data_o;
    // wire m2_req_i;
    // wire m2_we_i;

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

    // // jtag
    wire jtag_halt_req_o;
    // wire jtag_reset_req_o;
    // wire[`RegAddrBus] jtag_reg_addr_o;
    // wire[`RegBus] jtag_reg_data_o;
    // wire jtag_reg_we_o;
    // wire[`RegBus] jtag_reg_data_i;

    // tinyriscv
    wire[`INT_BUS] int_flag;

    // timer0
    wire timer0_int;

    // i2c
    wire iic_sda_in_zb;
    wire iic_sda_ctrl_zb;
    wire iic_sda_out_zb;

    // i2c wzx
    wire iic_sda_in_wzx;
    wire iic_sda_ctrl_wzx;
    wire iic_sda_out_wzx;

    assign int_flag = {7'h0, timer0_int};

    // ä½ç”µå¹³ç‚¹äº®LED
    assign halted_ind = ~jtag_halt_req_o;

    wire reg26_zb,reg27_zb;
    wire reg26_wzx,reg27_wzx;

    reg chip_sel_reg;
    reg chip_sel_reg_mid;

    always @(posedge clk) begin
        if (rst == `RstEnable) begin
            chip_sel_reg_mid <= 1'b0;
            chip_sel_reg <= 1'b0;
        end else begin
            chip_sel_reg_mid <= chip_sel;   // µÚÒ»¼¶Í¬²½
            chip_sel_reg <= chip_sel_reg_mid; // µÚ¶ş¼¶Í¬²½
        end
    end

    // always @(posedge clk)           
    // begin
    //     if(chip_sel_reg != chip_sel)                                 
    //         chip_sel_reg <= chip_sel;
    //     else chip_sel_reg <= chip_sel_reg;                            
    // end                                          
    always @ (posedge clk) begin
        if (rst == `RstEnable) begin
            over <= 1'b1;
            succ <= 1'b1;
        end else begin
            if(chip_sel_reg==1'b0) begin
                over <= ~reg26_zb;  // when = 1, run over
                succ <= ~reg27_zb;  // when = 1, run succ, otherwise fail
            end
            else begin
            over <= ~reg26_wzx;  // when = 1, run over
            succ <= ~reg27_wzx;  // when = 1, run succ, otherwise fail
            end
        end
    end

    // s7 selected wire
    assign m0_addr_i=(chip_sel_reg)?(m0_addr_i_wzx):(m0_addr_i_zb);
    assign m0_data_i=(chip_sel_reg)?(m0_data_i_wzx):(m0_data_i_zb);
    assign m0_req_i=(chip_sel_reg)?(m0_req_i_wzx):(m0_req_i_zb);
    assign m0_we_i=(chip_sel_reg)?(m0_we_i_wzx):(m0_we_i_zb);
    assign m1_addr_i=(chip_sel_reg)?(m1_addr_i_wzx):(m1_addr_i_zb);
    // assign jtag_reg_data_i=(chip_sel_reg)?(jtag_reg_data_i_wzx):(jtag_reg_data_i_zb);
    assign m0_data_o_wzx=m0_data_o;
    assign m0_data_o_zb=m0_data_o;
    assign m1_data_o_wzx=m1_data_o;
    assign m1_data_o_zb=m1_data_o;


    // tinyriscvå¤„ç†å™¨æ ¸æ¨¡å—ä¾‹åŒ–
    tinyriscv_zb u_tinyriscv_zb(
        .clk(clk),
        .rst(rst),
        .rib_ex_addr_o(m0_addr_i_zb),
        .rib_ex_data_i(m0_data_o_zb),
        .rib_ex_data_o(m0_data_i_zb),
        .rib_ex_req_o(m0_req_i_zb),
        .rib_ex_we_o(m0_we_i_zb),

        .rib_pc_addr_o(m1_addr_i_zb),
        .rib_pc_data_i(m1_data_o_zb),

        // .jtag_reg_addr_i(jtag_reg_addr_o),
        // .jtag_reg_data_i(jtag_reg_data_o),
        // .jtag_reg_we_i(jtag_reg_we_o),
        // .jtag_reg_data_o(jtag_reg_data_i_zb),

        .rib_hold_flag_i(rib_hold_flag_o),
        // .jtag_halt_flag_i(jtag_halt_req_o),
        // .jtag_reset_flag_i(jtag_reset_req_o),

        .int_i(int_flag),
        .reg26_zb(reg26_zb),
        .reg27_zb(reg27_zb)
    );

    // tinyriscvå¤„ç†å™¨æ ¸æ¨¡å—ä¾‹åŒ– wzx
    tinyriscv u_tinyriscv(
        .clk(clk),
        .rst(rst),
        .rib_ex_addr_o(m0_addr_i_wzx),  //è¯»ã?å†™å¤–è®¾çš„åœ°å?
        .rib_ex_data_i(m0_data_o_wzx),
        .rib_ex_data_o(m0_data_i_wzx),
        .rib_ex_req_o(m0_req_i_wzx),
        .rib_ex_we_o(m0_we_i_wzx),

        .rib_pc_addr_o(m1_addr_i_wzx),  //å–æŒ‡åœ°å€
        .rib_pc_data_i(m1_data_o_wzx),

        // .jtag_reg_addr_i(jtag_reg_addr_o),
        // .jtag_reg_data_i(jtag_reg_data_o),
        // .jtag_reg_we_i(jtag_reg_we_o),
        // .jtag_reg_data_o(jtag_reg_data_i_wzx),

        .rib_hold_flag_i(rib_hold_flag_o),
        // .jtag_halt_flag_i(jtag_halt_req_o),
        // .jtag_reset_flag_i(jtag_reset_req_o),

        .int_i(int_flag),
        .reg26_wzx(reg26_wzx),
        .reg27_wzx(reg27_wzx)
    );

    // romæ¨¡å—ä¾‹åŒ–
    rom u_rom(
        .clk(clk),
        .rst(rst),
        .we_i(s0_we_o),
        .addr_i(s0_addr_o),
        .data_i(s0_data_o),
        .data_o(s0_data_i)
    );

    // ramæ¨¡å—ä¾‹åŒ–
    ram u_ram(
        .clk(clk),
        .rst(rst),
        .we_i(s1_we_o),
        .addr_i(s1_addr_o),
        .data_i(s1_data_o),
        .data_o(s1_data_i)
    );

    // timeræ¨¡å—ä¾‹åŒ–
    timer timer_0(
        .clk(clk),
        .rst(rst),
        .data_i(s2_data_o),
        .addr_i(s2_addr_o),
        .we_i(s2_we_o),
        .data_o(s2_data_i),
        .int_sig_o(timer0_int)
    );

    wire[`MemBus] s3_data_i_wzx,s3_data_i_zb;
    wire uart_tx_pin_wzx , uart_tx_pin_zb;
    wire uart_rx_pin_wzx , uart_rx_pin_zb;
    assign  uart_rx_pin_wzx = uart_rx_pin ;
    assign  uart_rx_pin_zb = uart_rx_pin ;

    assign  s3_data_i = chip_sel_reg ? s3_data_i_wzx : s3_data_i_zb;
    assign  uart_tx_pin = chip_sel_reg ? uart_tx_pin_wzx : uart_tx_pin_zb;

    // uartæ¨¡å—ä¾‹åŒ–
    uart_zb uart_0(
        .clk(clk),
        .rst(rst),
        .we_i(s3_we_o),
        .addr_i(s3_addr_o),
        .data_i(s3_data_o),
        .data_o(s3_data_i_zb),
        .tx_pin(uart_tx_pin_zb),
        .rx_pin(uart_rx_pin_zb)
    );


    uart uart_1(
        .clk(clk),
        .rst(rst),
        .we_i(s3_we_o),
        .addr_i(s3_addr_o),
        .data_i(s3_data_o),
        .data_o(s3_data_i_wzx),
        .tx_pin(uart_tx_pin_wzx),
        .rx_pin(uart_rx_pin_wzx)
    );

    wire[`MemBus] s7_data_i_zb,s7_data_i_wzx;
    wire io_scl_zb;
    wire io_scl_wzx;
    assign  io_scl = chip_sel_reg ? io_scl_wzx : io_scl_zb;
    assign  s7_data_i = chip_sel_reg ? s7_data_i_wzx : s7_data_i_zb;

    assign iic_sda_in_zb = iic_sda_in;
    assign iic_sda_in_wzx = iic_sda_in;

    // I2C SDA·½Ïò¿ØÖÆÂß¼­
    assign iic_sda_ctrl = (chip_sel_reg && iic_sda_ctrl_wzx)||(!chip_sel_reg && iic_sda_ctrl_zb);

    // I2C SDAÊµÀı»¯
    assign iic_sda_out = (chip_sel_reg)?iic_sda_out_wzx:iic_sda_out_zb;


    // IICæ¨¡å—ä¾‹åŒ–
    IIC iic_0
    (
        .clk(clk),
        .rst(rst),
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
        .sys_clk(clk),
        .rst_n(rst),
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
        .clk(clk),
        .rst(rst),
        .we_i(s6_we_o),
        .addr_i(s6_addr_o),
        .data_i(s6_data_o),
        .data_o(s6_data_i),
        .PWM_0_o(pwm_out0),
        .PWM_1_o(pwm_out1),
        .PWM_2_o(pwm_out2),
        .PWM_3_o(pwm_out3)
    );

    // gpioæ¨¡å—ä¾‹åŒ–
    gpio gpio_0(
        .clk(clk),
        .rst(rst),
        .we_i(s4_we_o),
        .addr_i(s4_addr_o),
        .data_i(s4_data_o),
        .data_o(s4_data_i),
        .io_pin_i(gpio_in),
        .reg_ctrl(gpio_io_ctrl),
        .reg_data(gpio_out)
    );

    assign s5_data_i = 32'h0000;

    // ribæ¨¡å—ä¾‹åŒ–
    rib_zb u_rib(
        .clk(clk),
        .rst(rst),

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

//        // master 2 interface
//        .m2_addr_i(m2_addr_i),
//        .m2_data_i(m2_data_i),
//        .m2_data_o(m2_data_o),
//        .m2_req_i(m2_req_i),
//        .m2_we_i(m2_we_i),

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

    // ä¸²å£ä¸‹è½½æ¨¡å—ä¾‹åŒ–
    uart_debug u_uart_debug(
        .clk(clk),
        .rst(rst),
        .debug_en_i(uart_debug_pin),
        .req_o(m3_req_i),
        .mem_we_o(m3_we_i),
        .mem_addr_o(m3_addr_i),
        .mem_wdata_o(m3_data_i),
        .mem_rdata_i(m3_data_o)
    );

    // assign jtag_reg_we_o=1'b0;
    // assign jtag_reg_addr_o=5'b00000;
    // assign jtag_reg_data_o=32'h0000;
    // assign m2_we_i=1'b0;
    // assign m2_addr_i=32'h0000;
    // assign m2_data_o=32'h0000;
    // assign m2_req_i=1'b0;
    assign jtag_halt_req_o=1'b0;
    // assign jtag_reset_req_o=1'b0;
    
endmodule
