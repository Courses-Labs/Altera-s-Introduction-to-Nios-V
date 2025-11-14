package require -exact qsys 21.3

set DEVICE_FAMILY {Stratix 10}
set DEVICE {1SG280HU2F50E2VG}

# create the system
create_system sys
set_project_property DEVICE $DEVICE
set_project_property DEVICE_FAMILY $DEVICE_FAMILY
set_module_property FILE {sys.qsys}
set_module_property NAME {sys}

# add the IPs
add_component clock_in ip/sys/sys_clock_in.ip altera_clock_bridge
load_component clock_in
set_component_parameter_value EXPLICIT_CLOCK_RATE {50000000.0}
save_component

add_component reset_in ip/sys/sys_reset_in.ip altera_reset_bridge
load_component reset_in
set_component_parameter_value SYNCHRONOUS_EDGES {none}
save_component

add_component cpu ip/sys/cpu.ip intel_niosv_m
load_component cpu
set_component_parameter_value enableDebug {1}
set_component_parameter_value exceptionOffset {32}
set_component_parameter_value exceptionSlave {ram.s1}
set_component_parameter_value numGpr {32}
set_component_parameter_value resetOffset {0}
set_component_parameter_value resetSlave {ram.s1}
save_component

add_component ram ip/sys/ram.ip altera_avalon_onchip_memory2
load_component ram
set_component_parameter_value memorySize {131072}
set_component_parameter_value initMemContent {1}
set_component_parameter_value initializationFileName {ram.hex}
set_component_parameter_value useNonDefaultInitFile {1}
save_component

add_component jtag_uart ip/sys/jtag_uart.ip altera_avalon_jtag_uart

# add the connections
add_connection clock_in.out_clk/cpu.clk
add_connection clock_in.out_clk/jtag_uart.clk
add_connection clock_in.out_clk/ram.clk1

add_connection cpu.data_manager/cpu.dm_agent
set_connection_parameter_value cpu.data_manager/cpu.dm_agent baseAddress {0x00080000}
add_connection cpu.data_manager/cpu.timer_sw_agent
set_connection_parameter_value cpu.data_manager/cpu.timer_sw_agent baseAddress {0x00090000}
add_connection cpu.data_manager/jtag_uart.avalon_jtag_slave
set_connection_parameter_value cpu.data_manager/jtag_uart.avalon_jtag_slave baseAddress {0x00090078}
add_connection cpu.data_manager/ram.s1
set_connection_parameter_value cpu.data_manager/ram.s1 baseAddress {0x00000000}

add_connection cpu.instruction_manager/cpu.dm_agent
set_connection_parameter_value cpu.instruction_manager/cpu.dm_agent baseAddress {0x00080000}
add_connection cpu.instruction_manager/ram.s1
set_connection_parameter_value cpu.instruction_manager/ram.s1 baseAddress {0x00000000}

add_connection cpu.platform_irq_rx/jtag_uart.irq

add_connection reset_in.out_reset/cpu.reset
add_connection reset_in.out_reset/jtag_uart.reset
add_connection reset_in.out_reset/ram.reset1

# add the exports
set_interface_property clk EXPORT_OF clock_in.in_clk
set_interface_property reset EXPORT_OF reset_in.in_reset

# save the system
sync_sysinfo_parameters
save_system sys
