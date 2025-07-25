//Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2018.3 (win64) Build 2405991 Thu Dec  6 23:38:27 MST 2018
//Date        : Fri Jul 25 20:19:16 2025
//Host        : DESKTOP-FPKSN1P running 64-bit major release  (build 9200)
//Command     : generate_target RISC_BD.bd
//Design      : RISC_BD
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "RISC_BD,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=RISC_BD,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=4,numReposBlks=4,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=1,numPkgbdBlks=0,bdsource=USER,synth_mode=Global}" *) (* HW_HANDOFF = "RISC_BD.hwdef" *) 
module RISC_BD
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
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK, CLK_DOMAIN RISC_BD_clk, FREQ_HZ 100000000, INSERT_VIP 0, PHASE 0.000" *) input clk;
  inout [15:0]gpio_out;
  output io_scl;
  inout io_sda;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RST RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RST, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input rst;
  output succ;
  input uart_debug_pin;
  input uart_rx_pin;
  output uart_tx_pin;

  wire [15:0]Net;
  wire Net1;
  wire clk_1;
  wire rst_1;
  wire [3:0]tinyriscv_soc_top_jo_0_PWM_o;
  wire tinyriscv_soc_top_jo_0_io_scl;
  wire tinyriscv_soc_top_jo_0_succ;
  wire tinyriscv_soc_top_jo_0_uart_tx_pin;
  wire uart_debug_pin_1;
  wire uart_rx_pin_1;
  wire [0:0]xlconstant_0_dout;
  wire [0:0]xlconstant_1_dout;
  wire [2:0]xlslice_0_Dout;

  assign PWM_o[2:0] = xlslice_0_Dout;
  assign clk_1 = clk;
  assign io_scl = tinyriscv_soc_top_jo_0_io_scl;
  assign rst_1 = rst;
  assign succ = tinyriscv_soc_top_jo_0_succ;
  assign uart_debug_pin_1 = uart_debug_pin;
  assign uart_rx_pin_1 = uart_rx_pin;
  assign uart_tx_pin = tinyriscv_soc_top_jo_0_uart_tx_pin;
  RISC_BD_tinyriscv_soc_top_jo_0_0 tinyriscv_soc_top_jo_0
       (.PWM_o(tinyriscv_soc_top_jo_0_PWM_o),
        .chip_sel(xlconstant_1_dout),
        .clk(clk_1),
        .gpio_out(gpio_out[15:0]),
        .iic_sda_in(1'b0),
        .io_scl(tinyriscv_soc_top_jo_0_io_scl),
        .io_sda_wzx(io_sda),
        .jtag_TCK(xlconstant_0_dout),
        .jtag_TDI(xlconstant_0_dout),
        .jtag_TMS(xlconstant_0_dout),
        .rst(rst_1),
        .spi_miso(xlconstant_0_dout),
        .succ(tinyriscv_soc_top_jo_0_succ),
        .uart_debug_pin(uart_debug_pin_1),
        .uart_rx_pin(uart_rx_pin_1),
        .uart_tx_pin(tinyriscv_soc_top_jo_0_uart_tx_pin));
  RISC_BD_xlconstant_0_0 xlconstant_0
       (.dout(xlconstant_0_dout));
  RISC_BD_xlconstant_0_1 xlconstant_1
       (.dout(xlconstant_1_dout));
  RISC_BD_xlslice_0_0 xlslice_0
       (.Din(tinyriscv_soc_top_jo_0_PWM_o),
        .Dout(xlslice_0_Dout));
endmodule
