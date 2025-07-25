//Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2018.3 (win64) Build 2405991 Thu Dec  6 23:38:27 MST 2018
//Date        : Fri Jul 25 18:06:33 2025
//Host        : DESKTOP-FPKSN1P running 64-bit major release  (build 9200)
//Command     : generate_target RISC_BD_wrapper.bd
//Design      : RISC_BD_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module RISC_BD_wrapper
   (PWM_o,
    clk,
    gpio_out,
    io_scl,
    io_sda,
    rst,
    succ,
    uart_debug_pin,
    uart_rx_pin,
    uart_tx_pin);
  output [2:0]PWM_o;
  input clk;
  inout [15:0]gpio_out;
  output io_scl;
  inout io_sda;
  input rst;
  output succ;
  input uart_debug_pin;
  input uart_rx_pin;
  output uart_tx_pin;

  wire [2:0]PWM_o;
  wire clk;
  wire [15:0]gpio_out;
  wire io_scl;
  wire io_sda;
  wire rst;
  wire succ;
  wire uart_debug_pin;
  wire uart_rx_pin;
  wire uart_tx_pin;

  RISC_BD RISC_BD_i
       (.PWM_o(PWM_o),
        .clk(clk),
        .gpio_out(gpio_out),
        .io_scl(io_scl),
        .io_sda(io_sda),
        .rst(rst),
        .succ(succ),
        .uart_debug_pin(uart_debug_pin),
        .uart_rx_pin(uart_rx_pin),
        .uart_tx_pin(uart_tx_pin));
endmodule
