//Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2018.3 (win64) Build 2405991 Thu Dec  6 23:38:27 MST 2018
//Date        : Tue Aug  5 12:14:23 2025
//Host        : DESKTOP-FPKSN1P running 64-bit major release  (build 9200)
//Command     : generate_target design_2.bd
//Design      : design_2
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_2,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_2,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=2,numReposBlks=2,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=1,numPkgbdBlks=0,bdsource=USER,synth_mode=Global}" *) (* HW_HANDOFF = "design_2.hwdef" *) 
module design_2
   (clk,
    io_scl,
    io_sda,
    pwm_out0,
    pwm_out1,
    rst,
    uart_debug_pin,
    uart_rx_pin,
    uart_tx_pin);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK, ASSOCIATED_RESET rst, CLK_DOMAIN design_2_clk, FREQ_HZ 100000000, INSERT_VIP 0, PHASE 0.000" *) input clk;
  output io_scl;
  inout io_sda;
  output pwm_out0;
  output pwm_out1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RST RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RST, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input rst;
  input uart_debug_pin;
  input uart_rx_pin;
  output uart_tx_pin;

  wire Net1;
  wire clk_1;
  wire rst_1;
  wire tinyriscv_top_IO_0_io_scl;
  wire tinyriscv_top_IO_0_pwm_out0;
  wire tinyriscv_top_IO_0_pwm_out1;
  wire tinyriscv_top_IO_0_uart_tx_pin;
  wire uart_debug_pin_1;
  wire uart_rx_pin_1;
  wire [0:0]xlconstant_0_dout;

  assign clk_1 = clk;
  assign io_scl = tinyriscv_top_IO_0_io_scl;
  assign pwm_out0 = tinyriscv_top_IO_0_pwm_out0;
  assign pwm_out1 = tinyriscv_top_IO_0_pwm_out1;
  assign rst_1 = rst;
  assign uart_debug_pin_1 = uart_debug_pin;
  assign uart_rx_pin_1 = uart_rx_pin;
  assign uart_tx_pin = tinyriscv_top_IO_0_uart_tx_pin;
  design_2_tinyriscv_top_IO_0_0 tinyriscv_top_IO_0
       (.chip_sel(xlconstant_0_dout),
        .clk(clk_1),
        .io_scl(tinyriscv_top_IO_0_io_scl),
        .io_sda(io_sda),
        .pwm_out0(tinyriscv_top_IO_0_pwm_out0),
        .pwm_out1(tinyriscv_top_IO_0_pwm_out1),
        .rst(rst_1),
        .uart_debug_pin(uart_debug_pin_1),
        .uart_rx_pin(uart_rx_pin_1),
        .uart_tx_pin(tinyriscv_top_IO_0_uart_tx_pin));
  design_2_xlconstant_0_0 xlconstant_0
       (.dout(xlconstant_0_dout));
endmodule
