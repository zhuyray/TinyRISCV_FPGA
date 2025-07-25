// (c) Copyright 1995-2025 Xilinx, Inc. All rights reserved.
// 
// This file contains confidential and proprietary information
// of Xilinx, Inc. and is protected under U.S. and
// international copyright and other intellectual property
// laws.
// 
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// Xilinx, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) Xilinx shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or Xilinx had been advised of the
// possibility of the same.
// 
// CRITICAL APPLICATIONS
// Xilinx products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of Xilinx products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
// 
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
// 
// DO NOT MODIFY THIS FILE.


// IP VLNV: xilinx.com:module_ref:tinyriscv_soc_top_joint:1.0
// IP Revision: 1

(* X_CORE_INFO = "tinyriscv_soc_top_joint,Vivado 2018.3" *)
(* CHECK_LICENSE_TYPE = "RISC_BD_tinyriscv_soc_top_jo_0_0,tinyriscv_soc_top_joint,{}" *)
(* CORE_GENERATION_INFO = "RISC_BD_tinyriscv_soc_top_jo_0_0,tinyriscv_soc_top_joint,{x_ipProduct=Vivado 2018.3,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=tinyriscv_soc_top_joint,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *)
(* IP_DEFINITION_SOURCE = "module_ref" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module RISC_BD_tinyriscv_soc_top_jo_0_0 (
  clk,
  rst,
  over,
  succ,
  halted_ind,
  uart_debug_pin,
  uart_tx_pin,
  uart_rx_pin,
  gpio_out,
  jtag_TCK,
  jtag_TMS,
  jtag_TDI,
  jtag_TDO,
  spi_miso,
  spi_mosi,
  spi_ss,
  spi_clk,
  pwm_out0,
  pwm_out1,
  pwm_out2,
  pwm_out3,
  io_scl,
  io_sda_zb,
  io_sda_wzx,
  chip_sel
);

(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 100000000, PHASE 0.000, CLK_DOMAIN RISC_BD_clk, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *)
input wire clk;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst RST" *)
input wire rst;
output wire over;
output wire succ;
output wire halted_ind;
input wire uart_debug_pin;
output wire uart_tx_pin;
input wire uart_rx_pin;
inout wire [15 : 0] gpio_out;
input wire jtag_TCK;
input wire jtag_TMS;
input wire jtag_TDI;
output wire jtag_TDO;
input wire spi_miso;
output wire spi_mosi;
output wire spi_ss;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME spi_clk, FREQ_HZ 100000000, PHASE 0.000, CLK_DOMAIN RISC_BD_tinyriscv_soc_top_jo_0_0_spi_clk, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 spi_clk CLK" *)
output wire spi_clk;
output wire pwm_out0;
output wire pwm_out1;
output wire pwm_out2;
output wire pwm_out3;
output wire io_scl;
inout wire io_sda_zb;
inout wire io_sda_wzx;
input wire chip_sel;

  tinyriscv_soc_top_joint inst (
    .clk(clk),
    .rst(rst),
    .over(over),
    .succ(succ),
    .halted_ind(halted_ind),
    .uart_debug_pin(uart_debug_pin),
    .uart_tx_pin(uart_tx_pin),
    .uart_rx_pin(uart_rx_pin),
    .gpio_out(gpio_out),
    .jtag_TCK(jtag_TCK),
    .jtag_TMS(jtag_TMS),
    .jtag_TDI(jtag_TDI),
    .jtag_TDO(jtag_TDO),
    .spi_miso(spi_miso),
    .spi_mosi(spi_mosi),
    .spi_ss(spi_ss),
    .spi_clk(spi_clk),
    .pwm_out0(pwm_out0),
    .pwm_out1(pwm_out1),
    .pwm_out2(pwm_out2),
    .pwm_out3(pwm_out3),
    .io_scl(io_scl),
    .io_sda_zb(io_sda_zb),
    .io_sda_wzx(io_sda_wzx),
    .chip_sel(chip_sel)
  );
endmodule
