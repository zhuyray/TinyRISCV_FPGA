//Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2018.3 (win64) Build 2405991 Thu Dec  6 23:38:27 MST 2018
//Date        : Sat Jul 26 17:50:56 2025
//Host        : DESKTOP-FPKSN1P running 64-bit major release  (build 9200)
//Command     : generate_target design_1_wrapper.bd
//Design      : design_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_1_wrapper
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
  input clk;
  inout [15:0]gpio_out;
  output io_scl;
  inout io_sda;
  output pwm_out0;
  output pwm_out1;
  output pwm_out2;
  input rst;
  output succ;
  input uart_debug_pin;
  input uart_rx_pin;
  output uart_tx_pin;

  wire chip_sel;
  wire clk;
  wire [15:0]gpio_out;
  wire io_scl;
  wire io_sda;
  wire pwm_out0;
  wire pwm_out1;
  wire pwm_out2;
  wire rst;
  wire succ;
  wire uart_debug_pin;
  wire uart_rx_pin;
  wire uart_tx_pin;

  design_1 design_1_i
       (.chip_sel(chip_sel),
        .clk(clk),
        .gpio_out(gpio_out),
        .io_scl(io_scl),
        .io_sda(io_sda),
        .pwm_out0(pwm_out0),
        .pwm_out1(pwm_out1),
        .pwm_out2(pwm_out2),
        .rst(rst),
        .succ(succ),
        .uart_debug_pin(uart_debug_pin),
        .uart_rx_pin(uart_rx_pin),
        .uart_tx_pin(uart_tx_pin));
endmodule
