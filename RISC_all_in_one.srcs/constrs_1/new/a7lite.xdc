# 时钟约束50MHz
set_property -dict {PACKAGE_PIN J19 IOSTANDARD LVCMOS33} [get_ports clk]
create_clock -period 20.000 -name sys_clk_pin -waveform {0.000 10.000} -add [get_ports clk]
# create_generated_clock -add -name iic_clk_pin -source [get_ports {clk}] [get_pins {iic_0/iic_clk}]  -master_clock clk  -divide_by 32


# 时钟引脚

# 复位引脚
set_property IOSTANDARD LVCMOS33 [get_ports rst]
set_property PACKAGE_PIN AA1 [get_ports rst]

## 程序执行成功指示引脚 LED1
#set_property IOSTANDARD LVCMOS33 [get_ports succ]
#set_property PACKAGE_PIN M18 [get_ports succ]


# 串口发�?�引�?
set_property IOSTANDARD LVCMOS33 [get_ports uart_tx_pin]
set_property PACKAGE_PIN V2 [get_ports uart_tx_pin]

# 串口接收引脚
set_property IOSTANDARD LVCMOS33 [get_ports uart_rx_pin]
set_property PACKAGE_PIN U2 [get_ports uart_rx_pin]

# PWM 引脚  LED2
set_property IOSTANDARD LVCMOS33 [get_ports pwm_out0]
set_property PACKAGE_PIN M18 [get_ports pwm_out0]

# PWM 引脚  LED3
set_property IOSTANDARD LVCMOS33 [get_ports pwm_out1]
set_property PACKAGE_PIN N18 [get_ports pwm_out1]

## PWM 引脚  LED4
#set_property IOSTANDARD LVCMOS33 [get_ports pwm_out2]
#set_property PACKAGE_PIN C20 [get_ports pwm_out2]

# GPIO引脚  数码�?
set_property IOSTANDARD LVCMOS33 [get_ports {gpio[*]}]
# set_property PACKAGE_PIN J5 [get_ports {gpio[0]}]
# set_property PACKAGE_PIN M3 [get_ports {gpio[1]}]
# set_property PACKAGE_PIN J6 [get_ports {gpio[2]}]
# set_property PACKAGE_PIN H5 [get_ports {gpio[3]}]
# set_property PACKAGE_PIN G4 [get_ports {gpio[4]}]
# set_property PACKAGE_PIN K6 [get_ports {gpio[5]}]
# set_property PACKAGE_PIN K3 [get_ports {gpio[6]}]
# set_property PACKAGE_PIN H4 [get_ports {gpio[7]}]
# set_property PACKAGE_PIN M2 [get_ports {gpio[8]}]
# set_property PACKAGE_PIN N4 [get_ports {gpio[9]}]
# set_property PACKAGE_PIN L5 [get_ports {gpio[10]}]
# set_property PACKAGE_PIN L4 [get_ports {gpio[11]}]
set_property PACKAGE_PIN B20 [get_ports {gpio[12]}]
set_property PACKAGE_PIN F19 [get_ports {gpio[13]}]
set_property PACKAGE_PIN E19 [get_ports {gpio[14]}]
set_property PACKAGE_PIN C18 [get_ports {gpio[15]}]

# 左侧奇数引脚（GPIO奇数）约束
set_property IOSTANDARD LVCMOS33 [get_ports {gpio[8]}]
set_property PACKAGE_PIN W21 [get_ports {gpio[8]}]  # 左侧引脚1 → GPIO1

set_property IOSTANDARD LVCMOS33 [get_ports {gpio[0]}]
set_property PACKAGE_PIN N17 [get_ports {gpio[0]}]  # 左侧引脚3 → GPIO3

set_property IOSTANDARD LVCMOS33 [get_ports {gpio[7]}]
set_property PACKAGE_PIN P19 [get_ports {gpio[7]}]  # 左侧引脚5 → GPIO5

set_property IOSTANDARD LVCMOS33 [get_ports {gpio[2]}]
set_property PACKAGE_PIN R18 [get_ports {gpio[2]}]  # 左侧引脚7 → GPIO7

set_property IOSTANDARD LVCMOS33 [get_ports {gpio[6]}]
set_property PACKAGE_PIN T21 [get_ports {gpio[6]}]  # 左侧引脚9 → GPIO9

set_property IOSTANDARD LVCMOS33 [get_ports {gpio[1]}]
set_property PACKAGE_PIN U22 [get_ports {gpio[1]}]  # 左侧引脚11 → GPIO13（11无，用13替代）

set_property IOSTANDARD LVCMOS33 [get_ports pwm_out2]
set_property PACKAGE_PIN Y21 [get_ports pwm_out2]  # 左侧引脚13 → GPIO15

set_property IOSTANDARD LVCMOS33 [get_ports LED2]
set_property PACKAGE_PIN AA20 [get_ports LED2]  # 左侧引脚15 → GPIO17

set_property IOSTANDARD LVCMOS33 [get_ports LED4]
set_property PACKAGE_PIN AB21 [get_ports LED4]  # 左侧引脚17 → GPIO19

set_property IOSTANDARD LVCMOS33 [get_ports LED6]
set_property PACKAGE_PIN AA19 [get_ports LED6]  # 左侧引脚19 → GPIO21

set_property IOSTANDARD LVCMOS33 [get_ports chip_sel]
set_property PACKAGE_PIN U20 [get_ports chip_sel]  # 左侧引脚21 → GPIO23

set_property IOSTANDARD LVCMOS33 [get_ports SW5]
set_property PACKAGE_PIN Y18 [get_ports SW5]  # 左侧引脚23 → GPIO25

set_property IOSTANDARD LVCMOS33 [get_ports SW3]
set_property PACKAGE_PIN W19 [get_ports SW3]  # 左侧引脚25 → GPIO27

set_property IOSTANDARD LVCMOS33 [get_ports SW1]
set_property PACKAGE_PIN AA18 [get_ports SW1]  # 左侧引脚27 → GPIO31（29无，用31替代）

set_property IOSTANDARD LVCMOS33 [get_ports ROW2]
set_property PACKAGE_PIN V18 [get_ports ROW2]  # 左侧引脚29 → GPIO33

set_property IOSTANDARD LVCMOS33 [get_ports ROW3]
set_property PACKAGE_PIN V17 [get_ports ROW3]  # 左侧引脚31 → GPIO35

set_property IOSTANDARD LVCMOS33 [get_ports ROW4]
set_property PACKAGE_PIN U17 [get_ports ROW4]  # 左侧引脚33 → GPIO37

set_property IOSTANDARD LVCMOS33 [get_ports COL1]
set_property PACKAGE_PIN P14 [get_ports COL1]  # 左侧引脚35 → GPIO39


# 右侧偶数引脚（GPIO偶数）约束
set_property IOSTANDARD LVCMOS33 [get_ports {gpio[4]}]
set_property PACKAGE_PIN W22 [get_ports {gpio[4]}]  # 右侧引脚2 → GPIO2

set_property IOSTANDARD LVCMOS33 [get_ports {gpio[3]}]
set_property PACKAGE_PIN P17 [get_ports {gpio[3]}]  # 右侧引脚4 → GPIO4

set_property IOSTANDARD LVCMOS33 [get_ports {gpio[5]}]
set_property PACKAGE_PIN R19 [get_ports {gpio[5]}]  # 右侧引脚6 → GPIO6

set_property IOSTANDARD LVCMOS33 [get_ports {gpio[9]}]
set_property PACKAGE_PIN T18 [get_ports {gpio[9]}]  # 右侧引脚8 → GPIO8

set_property IOSTANDARD LVCMOS33 [get_ports {gpio[10]}]
set_property PACKAGE_PIN U21 [get_ports {gpio[10]}]  # 右侧引脚10 → GPIO10

set_property IOSTANDARD LVCMOS33 [get_ports {gpio[11]}]
set_property PACKAGE_PIN V22 [get_ports {gpio[11]}]  # 右侧引脚12 → GPIO14（12无，用14替代）

set_property IOSTANDARD LVCMOS33 [get_ports LED1]
set_property PACKAGE_PIN Y22 [get_ports LED1]  # 右侧引脚14 → GPIO16

set_property IOSTANDARD LVCMOS33 [get_ports LED3]
set_property PACKAGE_PIN AA21 [get_ports LED3]  # 右侧引脚16 → GPIO18

set_property IOSTANDARD LVCMOS33 [get_ports LED5]
set_property PACKAGE_PIN AB22 [get_ports LED5]  # 右侧引脚18 → GPIO20

set_property IOSTANDARD LVCMOS33 [get_ports LED7]
set_property PACKAGE_PIN AB20 [get_ports LED7]  # 右侧引脚20 → GPIO22

set_property IOSTANDARD LVCMOS33 [get_ports SW6]
set_property PACKAGE_PIN V20 [get_ports SW6]  # 右侧引脚22 → GPIO24

set_property IOSTANDARD LVCMOS33 [get_ports SW4]
set_property PACKAGE_PIN Y19 [get_ports SW4]  # 右侧引脚24 → GPIO26

set_property IOSTANDARD LVCMOS33 [get_ports SW2]
set_property PACKAGE_PIN W20 [get_ports SW2]  # 右侧引脚26 → GPIO28

set_property IOSTANDARD LVCMOS33 [get_ports SW0]
set_property PACKAGE_PIN AB18 [get_ports SW0]  # 右侧引脚28 → GPIO32（30无，用32替代）

set_property IOSTANDARD LVCMOS33 [get_ports COL2]
set_property PACKAGE_PIN V19 [get_ports COL2]  # 右侧引脚30 → GPIO34

set_property IOSTANDARD LVCMOS33 [get_ports COL3]
set_property PACKAGE_PIN W17 [get_ports COL3]  # 右侧引脚32 → GPIO36

set_property IOSTANDARD LVCMOS33 [get_ports ROW1]
set_property PACKAGE_PIN U18 [get_ports ROW1]  # 右侧引脚34 → GPIO38

set_property IOSTANDARD LVCMOS33 [get_ports COL4]
set_property PACKAGE_PIN R14 [get_ports COL4]  # 右侧引脚36 → GPIO40

# I2C ����
set_property IOSTANDARD LVCMOS33 [get_ports io_scl]
set_property PACKAGE_PIN B13 [get_ports io_scl]
set_property PULLUP true [get_ports io_scl]

set_property IOSTANDARD LVCMOS33 [get_ports io_sda]
set_property PACKAGE_PIN C13 [get_ports io_sda]
set_property PULLUP true [get_ports io_sda]

# Debug 引脚   key1
set_property IOSTANDARD LVCMOS33 [get_ports uart_debug_pin]
set_property PACKAGE_PIN W1 [get_ports uart_debug_pin]
