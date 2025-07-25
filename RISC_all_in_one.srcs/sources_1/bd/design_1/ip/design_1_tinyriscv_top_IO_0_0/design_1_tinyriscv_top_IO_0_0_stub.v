// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.3 (win64) Build 2405991 Thu Dec  6 23:38:27 MST 2018
// Date        : Fri Jul 25 21:20:55 2025
// Host        : DESKTOP-FPKSN1P running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/zhuyr/Desktop/Vivado-FPGAjoint/RISC_all_in_one/RISC_all_in_one.srcs/sources_1/bd/design_1/ip/design_1_tinyriscv_top_IO_0_0/design_1_tinyriscv_top_IO_0_0_stub.v
// Design      : design_1_tinyriscv_top_IO_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a35tfgg484-2
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "tinyriscv_top_IO,Vivado 2018.3" *)
module design_1_tinyriscv_top_IO_0_0(clk, rst, over, succ, halted_ind, uart_debug_pin, 
  uart_tx_pin, uart_rx_pin, gpio, io_sda_zb, io_sda_wzx, io_scl, pwm_out0, pwm_out1, pwm_out2, 
  pwm_out3, jtag_TCK, jtag_TMS, jtag_TDI, jtag_TDO, spi_miso, spi_mosi, spi_ss, spi_clk, chip_sel)
/* synthesis syn_black_box black_box_pad_pin="clk,rst,over,succ,halted_ind,uart_debug_pin,uart_tx_pin,uart_rx_pin,gpio[15:0],io_sda_zb,io_sda_wzx,io_scl,pwm_out0,pwm_out1,pwm_out2,pwm_out3,jtag_TCK,jtag_TMS,jtag_TDI,jtag_TDO,spi_miso,spi_mosi,spi_ss,spi_clk,chip_sel" */;
  input clk;
  input rst;
  output over;
  output succ;
  output halted_ind;
  input uart_debug_pin;
  output uart_tx_pin;
  input uart_rx_pin;
  inout [15:0]gpio;
  inout io_sda_zb;
  inout io_sda_wzx;
  output io_scl;
  output pwm_out0;
  output pwm_out1;
  output pwm_out2;
  output pwm_out3;
  input jtag_TCK;
  input jtag_TMS;
  input jtag_TDI;
  output jtag_TDO;
  input spi_miso;
  output spi_mosi;
  output spi_ss;
  output spi_clk;
  input chip_sel;
endmodule
