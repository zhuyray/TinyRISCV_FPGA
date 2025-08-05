//Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2018.3 (win64) Build 2405991 Thu Dec  6 23:38:27 MST 2018
//Date        : Tue Aug  5 12:14:23 2025
//Host        : DESKTOP-FPKSN1P running 64-bit major release  (build 9200)
//Command     : generate_target design_2_wrapper.bd
//Design      : design_2_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_2_wrapper
   (clk,
    io_scl,
    io_sda,
    pwm_out0,
    pwm_out1,
    rst,
    uart_debug_pin,
    uart_rx_pin,
    uart_tx_pin);
  input clk;
  output io_scl;
  inout io_sda;
  output pwm_out0;
  output pwm_out1;
  input rst;
  input uart_debug_pin;
  input uart_rx_pin;
  output uart_tx_pin;

  wire clk;
  wire io_scl;
  wire io_sda;
  wire pwm_out0;
  wire pwm_out1;
  wire rst;
  wire uart_debug_pin;
  wire uart_rx_pin;
  wire uart_tx_pin;

  design_2 design_2_i
       (.clk(clk),
        .io_scl(io_scl),
        .io_sda(io_sda),
        .pwm_out0(pwm_out0),
        .pwm_out1(pwm_out1),
        .rst(rst),
        .uart_debug_pin(uart_debug_pin),
        .uart_rx_pin(uart_rx_pin),
        .uart_tx_pin(uart_tx_pin));
endmodule
