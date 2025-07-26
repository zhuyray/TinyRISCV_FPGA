//Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2018.3 (win64) Build 2405991 Thu Dec  6 23:38:27 MST 2018
//Date        : Sat Jul 26 14:26:07 2025
//Host        : DESKTOP-FPKSN1P running 64-bit major release  (build 9200)
//Command     : generate_target RISC_BD.bd
//Design      : RISC_BD
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "RISC_BD,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=RISC_BD,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=2,numReposBlks=2,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=2,numPkgbdBlks=0,bdsource=USER,synth_mode=Global}" *) (* HW_HANDOFF = "RISC_BD.hwdef" *) 
module RISC_BD
   (chip_sel,
    clk,
    gpio_out,
    io_scl,
    io_sda,
    pwm_out0,
    pwm_out1,
    pwm_out2,
    rst,
    succ,
    uart_debug_pin,
    uart_rx_pin,
    uart_tx_pin);
  input chip_sel;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK, ASSOCIATED_RESET rst, CLK_DOMAIN RISC_BD_clk, FREQ_HZ 100000000, INSERT_VIP 0, PHASE 0.000" *) input clk;
  inout [15:0]gpio_out;
  output io_scl;
  inout io_sda;
  output pwm_out0;
  output pwm_out1;
  output pwm_out2;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RST RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RST, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input rst;
  output succ;
  input uart_debug_pin;
  input uart_rx_pin;
  output uart_tx_pin;

  wire [15:0]Net;
  wire Net1;
  wire chip_sel_1;
  wire clk_1;
  wire rst_1;
  wire tinyriscv_soc_top_jo_0_io_scl;
  wire tinyriscv_soc_top_jo_0_pwm_out0;
  wire tinyriscv_soc_top_jo_0_pwm_out1;
  wire tinyriscv_soc_top_jo_0_pwm_out2;
  wire tinyriscv_soc_top_jo_0_succ;
  wire tinyriscv_soc_top_jo_0_uart_tx_pin;
  wire toggle_switch_0_switch_out;
  wire uart_debug_pin_1;
  wire uart_rx_pin_1;

  assign chip_sel_1 = chip_sel;
  assign clk_1 = clk;
  assign io_scl = tinyriscv_soc_top_jo_0_io_scl;
  assign pwm_out0 = tinyriscv_soc_top_jo_0_pwm_out0;
  assign pwm_out1 = tinyriscv_soc_top_jo_0_pwm_out1;
  assign pwm_out2 = tinyriscv_soc_top_jo_0_pwm_out2;
  assign rst_1 = rst;
  assign succ = tinyriscv_soc_top_jo_0_succ;
  assign uart_debug_pin_1 = uart_debug_pin;
  assign uart_rx_pin_1 = uart_rx_pin;
  assign uart_tx_pin = tinyriscv_soc_top_jo_0_uart_tx_pin;
  RISC_BD_tinyriscv_soc_top_jo_0_0 tinyriscv_soc_top_jo_0
       (.chip_sel(toggle_switch_0_switch_out),
        .clk(clk_1),
        .gpio_core(gpio_out[15:0]),
        .io_scl(tinyriscv_soc_top_jo_0_io_scl),
        .io_sda(io_sda),
        .pwm_out0(tinyriscv_soc_top_jo_0_pwm_out0),
        .pwm_out1(tinyriscv_soc_top_jo_0_pwm_out1),
        .pwm_out2(tinyriscv_soc_top_jo_0_pwm_out2),
        .rst(rst_1),
        .succ(tinyriscv_soc_top_jo_0_succ),
        .uart_debug_pin(uart_debug_pin_1),
        .uart_rx_pin(uart_rx_pin_1),
        .uart_tx_pin(tinyriscv_soc_top_jo_0_uart_tx_pin));
  RISC_BD_toggle_switch_0_0 toggle_switch_0
       (.button_in(chip_sel_1),
        .clk(clk_1),
        .rst(rst_1),
        .switch_out(toggle_switch_0_switch_out));
endmodule
