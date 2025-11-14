# (C) 2001-2023 Intel Corporation. All rights reserved.
# Your use of Intel Corporation's design tools, logic functions and other 
# software and tools, and its AMPP partner logic functions, and any output 
# files from any of the foregoing (including device programming or simulation 
# files), and any associated documentation or information are expressly subject 
# to the terms and conditions of the Intel Program License Subscription 
# Agreement, Intel FPGA IP License Agreement, or other applicable 
# license agreement, including, without limitation, that your use is for the 
# sole purpose of programming logic devices manufactured by Intel and sold by 
# Intel or its authorized distributors.  Please refer to the applicable 
# agreement for further details.


package require -exact qsys 21.3

# create the system "sys"
proc do_create_sys {} {
	# create the system
	create_system sys
	set_project_property BOARD {Intel Agilex 7 F-Series FPGA Development Kit DK-DEV-AGF014EA}
	set_project_property DEVICE {AGFB014R24B2E2V}
	set_project_property DEVICE_FAMILY {Agilex 7}
	set_project_property HIDE_FROM_IP_CATALOG {false}
	set_use_testbench_naming_pattern 0 {}

	# add HDL parameters

	# add the components
	add_component clock_in ip/sys/sys_clock_in.ip altera_clock_bridge clock_in
	load_component clock_in
	set_component_parameter_value EXPLICIT_CLOCK_RATE {50000000.0}
	set_component_parameter_value NUM_CLOCK_OUTPUTS {1}
	set_component_project_property HIDE_FROM_IP_CATALOG {false}
	save_component
	load_instantiation clock_in
	remove_instantiation_interfaces_and_ports
	add_instantiation_interface in_clk clock INPUT
	set_instantiation_interface_parameter_value in_clk clockRate {0}
	set_instantiation_interface_parameter_value in_clk externallyDriven {false}
	set_instantiation_interface_parameter_value in_clk ptfSchematicName {}
	add_instantiation_interface_port in_clk in_clk clk 1 STD_LOGIC Input
	add_instantiation_interface out_clk clock OUTPUT
	set_instantiation_interface_parameter_value out_clk associatedDirectClock {in_clk}
	set_instantiation_interface_parameter_value out_clk clockRate {50000000}
	set_instantiation_interface_parameter_value out_clk clockRateKnown {true}
	set_instantiation_interface_parameter_value out_clk externallyDriven {false}
	set_instantiation_interface_parameter_value out_clk ptfSchematicName {}
	set_instantiation_interface_sysinfo_parameter_value out_clk clock_rate {50000000}
	add_instantiation_interface_port out_clk out_clk clk 1 STD_LOGIC Output
	save_instantiation
	add_component custom_pe_2_0 ip/sys/sys_custom_pe_2_0.ip custom_pe_2 custom_pe_2_0
	load_component custom_pe_2_0
	set_component_project_property HIDE_FROM_IP_CATALOG {false}
	save_component
	load_instantiation custom_pe_2_0
	remove_instantiation_interfaces_and_ports
	add_instantiation_interface niosv_custom_instruction_subordinate niosv_custom_instruction INPUT
	add_instantiation_interface_port niosv_custom_instruction_subordinate alu_result alu_result 32 STD_LOGIC_VECTOR Input
	add_instantiation_interface_port niosv_custom_instruction_subordinate clk clk 1 STD_LOGIC Input
	add_instantiation_interface_port niosv_custom_instruction_subordinate ctrl ctrl 32 STD_LOGIC_VECTOR Input
	add_instantiation_interface_port niosv_custom_instruction_subordinate data0 data0 32 STD_LOGIC_VECTOR Input
	add_instantiation_interface_port niosv_custom_instruction_subordinate data1 data1 32 STD_LOGIC_VECTOR Input
	add_instantiation_interface_port niosv_custom_instruction_subordinate done done 1 STD_LOGIC Output
	add_instantiation_interface_port niosv_custom_instruction_subordinate enable enable 1 STD_LOGIC Input
	add_instantiation_interface_port niosv_custom_instruction_subordinate reset reset 1 STD_LOGIC Input
	add_instantiation_interface_port niosv_custom_instruction_subordinate result result 32 STD_LOGIC_VECTOR Output
	save_instantiation
	
	add_component intel_niosv_g_0 ip/sys/sys_intel_niosv_g_0.ip intel_niosv_g intel_niosv_g_0
	load_component intel_niosv_g_0
	apply_component_preset intel_niosv_g_0
	save_component
	
	add_component jtag_uart_0 ip/sys/sys_jtag_uart_0.ip altera_avalon_jtag_uart jtag_uart_0
	load_component jtag_uart_0
	apply_component_preset jtag_uart_0
	save_component

	add_component onchip_memory2_0 ip/sys/sys_onchip_memory2_0.ip altera_avalon_onchip_memory2 onchip_memory2_0
	load_component onchip_memory2_0
	apply_component_preset onchip_memory2_0
	save_component

	add_component reset_in ip/sys/sys_reset_in.ip altera_reset_bridge reset_in
	load_component reset_in
	set_component_parameter_value ACTIVE_LOW_RESET {0}
	set_component_parameter_value NUM_RESET_OUTPUTS {1}
	set_component_parameter_value SYNCHRONOUS_EDGES {deassert}
	set_component_parameter_value SYNC_RESET {0}
	set_component_parameter_value USE_RESET_REQUEST {0}
	set_component_project_property HIDE_FROM_IP_CATALOG {false}
	save_component
	load_instantiation reset_in
	remove_instantiation_interfaces_and_ports
	add_instantiation_interface clk clock INPUT
	set_instantiation_interface_parameter_value clk clockRate {0}
	set_instantiation_interface_parameter_value clk externallyDriven {false}
	set_instantiation_interface_parameter_value clk ptfSchematicName {}
	add_instantiation_interface_port clk clk clk 1 STD_LOGIC Input
	add_instantiation_interface in_reset reset INPUT
	set_instantiation_interface_parameter_value in_reset associatedClock {clk}
	set_instantiation_interface_parameter_value in_reset synchronousEdges {DEASSERT}
	add_instantiation_interface_port in_reset in_reset reset 1 STD_LOGIC Input
	add_instantiation_interface out_reset reset OUTPUT
	set_instantiation_interface_parameter_value out_reset associatedClock {clk}
	set_instantiation_interface_parameter_value out_reset associatedDirectReset {in_reset}
	set_instantiation_interface_parameter_value out_reset associatedResetSinks {in_reset}
	set_instantiation_interface_parameter_value out_reset synchronousEdges {DEASSERT}
	add_instantiation_interface_port out_reset out_reset reset 1 STD_LOGIC Output
	save_instantiation
	add_component sys_custom_pe_1_0 ip/sys/sys_custom_pe_1_0.ip custom_pe_1 sys_custom_pe_1_0
	load_component sys_custom_pe_1_0
	set_component_project_property HIDE_FROM_IP_CATALOG {false}
	save_component
	load_instantiation sys_custom_pe_1_0
	remove_instantiation_interfaces_and_ports
	add_instantiation_interface niosv_custom_instruction_subordinate niosv_custom_instruction INPUT
	add_instantiation_interface_port niosv_custom_instruction_subordinate alu_result alu_result 32 STD_LOGIC_VECTOR Input
	add_instantiation_interface_port niosv_custom_instruction_subordinate clk clk 1 STD_LOGIC Input
	add_instantiation_interface_port niosv_custom_instruction_subordinate ctrl ctrl 32 STD_LOGIC_VECTOR Input
	add_instantiation_interface_port niosv_custom_instruction_subordinate data0 data0 32 STD_LOGIC_VECTOR Input
	add_instantiation_interface_port niosv_custom_instruction_subordinate data1 data1 32 STD_LOGIC_VECTOR Input
	add_instantiation_interface_port niosv_custom_instruction_subordinate done done 1 STD_LOGIC Output
	add_instantiation_interface_port niosv_custom_instruction_subordinate enable enable 1 STD_LOGIC Input
	add_instantiation_interface_port niosv_custom_instruction_subordinate reset reset 1 STD_LOGIC Input
	add_instantiation_interface_port niosv_custom_instruction_subordinate result result 32 STD_LOGIC_VECTOR Output
	save_instantiation

	# add wirelevel expressions

	# preserve ports for debug

	# add the connections
	add_connection clock_in.out_clk/intel_niosv_g_0.clk
	set_connection_parameter_value clock_in.out_clk/intel_niosv_g_0.clk clockDomainSysInfo {1}
	set_connection_parameter_value clock_in.out_clk/intel_niosv_g_0.clk clockRateSysInfo {50000000.0}
	set_connection_parameter_value clock_in.out_clk/intel_niosv_g_0.clk clockResetSysInfo {}
	set_connection_parameter_value clock_in.out_clk/intel_niosv_g_0.clk resetDomainSysInfo {1}
	add_connection clock_in.out_clk/jtag_uart_0.clk
	set_connection_parameter_value clock_in.out_clk/jtag_uart_0.clk clockDomainSysInfo {1}
	set_connection_parameter_value clock_in.out_clk/jtag_uart_0.clk clockRateSysInfo {50000000.0}
	set_connection_parameter_value clock_in.out_clk/jtag_uart_0.clk clockResetSysInfo {}
	set_connection_parameter_value clock_in.out_clk/jtag_uart_0.clk resetDomainSysInfo {1}
	add_connection clock_in.out_clk/onchip_memory2_0.clk1
	set_connection_parameter_value clock_in.out_clk/onchip_memory2_0.clk1 clockDomainSysInfo {1}
	set_connection_parameter_value clock_in.out_clk/onchip_memory2_0.clk1 clockRateSysInfo {50000000.0}
	set_connection_parameter_value clock_in.out_clk/onchip_memory2_0.clk1 clockResetSysInfo {}
	set_connection_parameter_value clock_in.out_clk/onchip_memory2_0.clk1 resetDomainSysInfo {1}
	add_connection clock_in.out_clk/reset_in.clk
	set_connection_parameter_value clock_in.out_clk/reset_in.clk clockDomainSysInfo {1}
	set_connection_parameter_value clock_in.out_clk/reset_in.clk clockRateSysInfo {50000000.0}
	set_connection_parameter_value clock_in.out_clk/reset_in.clk clockResetSysInfo {}
	set_connection_parameter_value clock_in.out_clk/reset_in.clk resetDomainSysInfo {1}
	add_connection intel_niosv_g_0.ci_custom0/sys_custom_pe_1_0.niosv_custom_instruction_subordinate
	set_connection_parameter_value intel_niosv_g_0.ci_custom0/sys_custom_pe_1_0.niosv_custom_instruction_subordinate CIName {}
	set_connection_parameter_value intel_niosv_g_0.ci_custom0/sys_custom_pe_1_0.niosv_custom_instruction_subordinate CINameUpgrade {}
	set_connection_parameter_value intel_niosv_g_0.ci_custom0/sys_custom_pe_1_0.niosv_custom_instruction_subordinate baseAddress {0.0}
	set_connection_parameter_value intel_niosv_g_0.ci_custom0/sys_custom_pe_1_0.niosv_custom_instruction_subordinate customInstructionSubordinates {}
	add_connection intel_niosv_g_0.ci_custom1/custom_pe_2_0.niosv_custom_instruction_subordinate
	set_connection_parameter_value intel_niosv_g_0.ci_custom1/custom_pe_2_0.niosv_custom_instruction_subordinate CIName {}
	set_connection_parameter_value intel_niosv_g_0.ci_custom1/custom_pe_2_0.niosv_custom_instruction_subordinate CINameUpgrade {}
	set_connection_parameter_value intel_niosv_g_0.ci_custom1/custom_pe_2_0.niosv_custom_instruction_subordinate baseAddress {0.0}
	set_connection_parameter_value intel_niosv_g_0.ci_custom1/custom_pe_2_0.niosv_custom_instruction_subordinate customInstructionSubordinates {}
	add_connection intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent addressMapSysInfo {<address-map><slave name='onchip_memory2_0.s1' start='0x0' end='0xA0000' datawidth='32' /><slave name='intel_niosv_g_0.dm_agent' start='0x100000' end='0x110000' datawidth='32' /><slave name='intel_niosv_g_0.timer_sw_agent' start='0x110000' end='0x110040' datawidth='32' /><slave name='jtag_uart_0.avalon_jtag_slave' start='0x110040' end='0x110048' datawidth='32' /></address-map>}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent addressWidthSysInfo {21}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent arbitrationPriority {1}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent baseAddress {0x00100000}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent defaultConnection {0}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent domainAlias {}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent qsys_mm.burstAdapterImplementation {GENERIC_CONVERTER}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent qsys_mm.clockCrossingAdapter {HANDSHAKE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent qsys_mm.enableAllPipelines {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent qsys_mm.enableEccProtection {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent qsys_mm.enableInstrumentation {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent qsys_mm.enableOutOfOrderSupport {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent qsys_mm.insertDefaultSlave {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent qsys_mm.interconnectResetSource {DEFAULT}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent qsys_mm.interconnectType {STANDARD}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent qsys_mm.maxAdditionalLatency {1}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent qsys_mm.optimizeRdFifoSize {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent qsys_mm.piplineType {PIPELINE_STAGE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent qsys_mm.responseFifoType {REGISTER_BASED}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent qsys_mm.syncResets {TRUE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent qsys_mm.widthAdapterImplementation {GENERIC_CONVERTER}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent slaveDataWidthSysInfo {-1}
	add_connection intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent addressMapSysInfo {<address-map><slave name='onchip_memory2_0.s1' start='0x0' end='0xA0000' datawidth='32' /><slave name='intel_niosv_g_0.dm_agent' start='0x100000' end='0x110000' datawidth='32' /><slave name='intel_niosv_g_0.timer_sw_agent' start='0x110000' end='0x110040' datawidth='32' /><slave name='jtag_uart_0.avalon_jtag_slave' start='0x110040' end='0x110048' datawidth='32' /></address-map>}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent addressWidthSysInfo {21}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent arbitrationPriority {1}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent baseAddress {0x00110000}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent defaultConnection {0}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent domainAlias {}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent qsys_mm.burstAdapterImplementation {GENERIC_CONVERTER}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent qsys_mm.clockCrossingAdapter {HANDSHAKE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent qsys_mm.enableAllPipelines {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent qsys_mm.enableEccProtection {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent qsys_mm.enableInstrumentation {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent qsys_mm.enableOutOfOrderSupport {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent qsys_mm.insertDefaultSlave {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent qsys_mm.interconnectResetSource {DEFAULT}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent qsys_mm.interconnectType {STANDARD}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent qsys_mm.maxAdditionalLatency {1}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent qsys_mm.optimizeRdFifoSize {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent qsys_mm.piplineType {PIPELINE_STAGE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent qsys_mm.responseFifoType {REGISTER_BASED}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent qsys_mm.syncResets {TRUE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent qsys_mm.widthAdapterImplementation {GENERIC_CONVERTER}
	set_connection_parameter_value intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent slaveDataWidthSysInfo {-1}
	add_connection intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave
	set_connection_parameter_value intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave addressMapSysInfo {<address-map><slave name='onchip_memory2_0.s1' start='0x0' end='0xA0000' datawidth='32' /><slave name='intel_niosv_g_0.dm_agent' start='0x100000' end='0x110000' datawidth='32' /><slave name='intel_niosv_g_0.timer_sw_agent' start='0x110000' end='0x110040' datawidth='32' /><slave name='jtag_uart_0.avalon_jtag_slave' start='0x110040' end='0x110048' datawidth='32' /></address-map>}
	set_connection_parameter_value intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave addressWidthSysInfo {21}
	set_connection_parameter_value intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave arbitrationPriority {1}
	set_connection_parameter_value intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave baseAddress {0x00110040}
	set_connection_parameter_value intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave defaultConnection {0}
	set_connection_parameter_value intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave domainAlias {}
	set_connection_parameter_value intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave qsys_mm.burstAdapterImplementation {GENERIC_CONVERTER}
	set_connection_parameter_value intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave qsys_mm.clockCrossingAdapter {HANDSHAKE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave qsys_mm.enableAllPipelines {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave qsys_mm.enableEccProtection {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave qsys_mm.enableInstrumentation {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave qsys_mm.enableOutOfOrderSupport {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave qsys_mm.insertDefaultSlave {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave qsys_mm.interconnectResetSource {DEFAULT}
	set_connection_parameter_value intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave qsys_mm.interconnectType {STANDARD}
	set_connection_parameter_value intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave qsys_mm.maxAdditionalLatency {1}
	set_connection_parameter_value intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave qsys_mm.optimizeRdFifoSize {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave qsys_mm.piplineType {PIPELINE_STAGE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave qsys_mm.responseFifoType {REGISTER_BASED}
	set_connection_parameter_value intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave qsys_mm.syncResets {TRUE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave qsys_mm.widthAdapterImplementation {GENERIC_CONVERTER}
	set_connection_parameter_value intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave slaveDataWidthSysInfo {-1}
	add_connection intel_niosv_g_0.data_manager/onchip_memory2_0.s1
	set_connection_parameter_value intel_niosv_g_0.data_manager/onchip_memory2_0.s1 addressMapSysInfo {<address-map><slave name='onchip_memory2_0.s1' start='0x0' end='0xA0000' datawidth='32' /><slave name='intel_niosv_g_0.dm_agent' start='0x100000' end='0x110000' datawidth='32' /><slave name='intel_niosv_g_0.timer_sw_agent' start='0x110000' end='0x110040' datawidth='32' /><slave name='jtag_uart_0.avalon_jtag_slave' start='0x110040' end='0x110048' datawidth='32' /></address-map>}
	set_connection_parameter_value intel_niosv_g_0.data_manager/onchip_memory2_0.s1 addressWidthSysInfo {21}
	set_connection_parameter_value intel_niosv_g_0.data_manager/onchip_memory2_0.s1 arbitrationPriority {1}
	set_connection_parameter_value intel_niosv_g_0.data_manager/onchip_memory2_0.s1 baseAddress {0x0000}
	set_connection_parameter_value intel_niosv_g_0.data_manager/onchip_memory2_0.s1 defaultConnection {0}
	set_connection_parameter_value intel_niosv_g_0.data_manager/onchip_memory2_0.s1 domainAlias {}
	set_connection_parameter_value intel_niosv_g_0.data_manager/onchip_memory2_0.s1 qsys_mm.burstAdapterImplementation {GENERIC_CONVERTER}
	set_connection_parameter_value intel_niosv_g_0.data_manager/onchip_memory2_0.s1 qsys_mm.clockCrossingAdapter {HANDSHAKE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/onchip_memory2_0.s1 qsys_mm.enableAllPipelines {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/onchip_memory2_0.s1 qsys_mm.enableEccProtection {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/onchip_memory2_0.s1 qsys_mm.enableInstrumentation {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/onchip_memory2_0.s1 qsys_mm.enableOutOfOrderSupport {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/onchip_memory2_0.s1 qsys_mm.insertDefaultSlave {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/onchip_memory2_0.s1 qsys_mm.interconnectResetSource {DEFAULT}
	set_connection_parameter_value intel_niosv_g_0.data_manager/onchip_memory2_0.s1 qsys_mm.interconnectType {STANDARD}
	set_connection_parameter_value intel_niosv_g_0.data_manager/onchip_memory2_0.s1 qsys_mm.maxAdditionalLatency {1}
	set_connection_parameter_value intel_niosv_g_0.data_manager/onchip_memory2_0.s1 qsys_mm.optimizeRdFifoSize {FALSE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/onchip_memory2_0.s1 qsys_mm.piplineType {PIPELINE_STAGE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/onchip_memory2_0.s1 qsys_mm.responseFifoType {REGISTER_BASED}
	set_connection_parameter_value intel_niosv_g_0.data_manager/onchip_memory2_0.s1 qsys_mm.syncResets {TRUE}
	set_connection_parameter_value intel_niosv_g_0.data_manager/onchip_memory2_0.s1 qsys_mm.widthAdapterImplementation {GENERIC_CONVERTER}
	set_connection_parameter_value intel_niosv_g_0.data_manager/onchip_memory2_0.s1 slaveDataWidthSysInfo {-1}
	add_connection intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent addressMapSysInfo {<address-map><slave name='onchip_memory2_0.s1' start='0x0' end='0xA0000' datawidth='32' /><slave name='intel_niosv_g_0.dm_agent' start='0x100000' end='0x110000' datawidth='32' /></address-map>}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent addressWidthSysInfo {21}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent arbitrationPriority {1}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent baseAddress {0x00100000}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent defaultConnection {0}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent domainAlias {}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent qsys_mm.burstAdapterImplementation {GENERIC_CONVERTER}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent qsys_mm.clockCrossingAdapter {HANDSHAKE}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent qsys_mm.enableAllPipelines {FALSE}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent qsys_mm.enableEccProtection {FALSE}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent qsys_mm.enableInstrumentation {FALSE}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent qsys_mm.enableOutOfOrderSupport {FALSE}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent qsys_mm.insertDefaultSlave {FALSE}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent qsys_mm.interconnectResetSource {DEFAULT}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent qsys_mm.interconnectType {STANDARD}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent qsys_mm.maxAdditionalLatency {1}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent qsys_mm.optimizeRdFifoSize {FALSE}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent qsys_mm.piplineType {PIPELINE_STAGE}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent qsys_mm.responseFifoType {REGISTER_BASED}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent qsys_mm.syncResets {TRUE}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent qsys_mm.widthAdapterImplementation {GENERIC_CONVERTER}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent slaveDataWidthSysInfo {-1}
	add_connection intel_niosv_g_0.instruction_manager/onchip_memory2_0.s1
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/onchip_memory2_0.s1 addressMapSysInfo {<address-map><slave name='onchip_memory2_0.s1' start='0x0' end='0xA0000' datawidth='32' /><slave name='intel_niosv_g_0.dm_agent' start='0x100000' end='0x110000' datawidth='32' /></address-map>}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/onchip_memory2_0.s1 addressWidthSysInfo {21}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/onchip_memory2_0.s1 arbitrationPriority {1}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/onchip_memory2_0.s1 baseAddress {0x0000}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/onchip_memory2_0.s1 defaultConnection {0}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/onchip_memory2_0.s1 domainAlias {}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/onchip_memory2_0.s1 qsys_mm.burstAdapterImplementation {GENERIC_CONVERTER}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/onchip_memory2_0.s1 qsys_mm.clockCrossingAdapter {HANDSHAKE}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/onchip_memory2_0.s1 qsys_mm.enableAllPipelines {FALSE}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/onchip_memory2_0.s1 qsys_mm.enableEccProtection {FALSE}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/onchip_memory2_0.s1 qsys_mm.enableInstrumentation {FALSE}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/onchip_memory2_0.s1 qsys_mm.enableOutOfOrderSupport {FALSE}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/onchip_memory2_0.s1 qsys_mm.insertDefaultSlave {FALSE}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/onchip_memory2_0.s1 qsys_mm.interconnectResetSource {DEFAULT}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/onchip_memory2_0.s1 qsys_mm.interconnectType {STANDARD}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/onchip_memory2_0.s1 qsys_mm.maxAdditionalLatency {1}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/onchip_memory2_0.s1 qsys_mm.optimizeRdFifoSize {FALSE}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/onchip_memory2_0.s1 qsys_mm.piplineType {PIPELINE_STAGE}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/onchip_memory2_0.s1 qsys_mm.responseFifoType {REGISTER_BASED}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/onchip_memory2_0.s1 qsys_mm.syncResets {TRUE}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/onchip_memory2_0.s1 qsys_mm.widthAdapterImplementation {GENERIC_CONVERTER}
	set_connection_parameter_value intel_niosv_g_0.instruction_manager/onchip_memory2_0.s1 slaveDataWidthSysInfo {-1}
	add_connection intel_niosv_g_0.platform_irq_rx/jtag_uart_0.irq
	set_connection_parameter_value intel_niosv_g_0.platform_irq_rx/jtag_uart_0.irq interruptsUsedSysInfo {1}
	set_connection_parameter_value intel_niosv_g_0.platform_irq_rx/jtag_uart_0.irq irqNumber {0}
	add_connection reset_in.out_reset/intel_niosv_g_0.reset
	set_connection_parameter_value reset_in.out_reset/intel_niosv_g_0.reset clockDomainSysInfo {2}
	set_connection_parameter_value reset_in.out_reset/intel_niosv_g_0.reset clockResetSysInfo {}
	set_connection_parameter_value reset_in.out_reset/intel_niosv_g_0.reset resetDomainSysInfo {2}
	add_connection reset_in.out_reset/jtag_uart_0.reset
	set_connection_parameter_value reset_in.out_reset/jtag_uart_0.reset clockDomainSysInfo {2}
	set_connection_parameter_value reset_in.out_reset/jtag_uart_0.reset clockResetSysInfo {}
	set_connection_parameter_value reset_in.out_reset/jtag_uart_0.reset resetDomainSysInfo {2}
	add_connection reset_in.out_reset/onchip_memory2_0.reset1
	set_connection_parameter_value reset_in.out_reset/onchip_memory2_0.reset1 clockDomainSysInfo {2}
	set_connection_parameter_value reset_in.out_reset/onchip_memory2_0.reset1 clockResetSysInfo {}
	set_connection_parameter_value reset_in.out_reset/onchip_memory2_0.reset1 resetDomainSysInfo {2}

	# add the exports
	set_interface_property clk EXPORT_OF clock_in.in_clk
	set_interface_property reset EXPORT_OF reset_in.in_reset

	# set values for exposed HDL parameters
	set_domain_assignment intel_niosv_g_0.data_manager qsys_mm.burstAdapterImplementation GENERIC_CONVERTER
	set_domain_assignment intel_niosv_g_0.data_manager qsys_mm.clockCrossingAdapter HANDSHAKE
	set_domain_assignment intel_niosv_g_0.data_manager qsys_mm.enableAllPipelines FALSE
	set_domain_assignment intel_niosv_g_0.data_manager qsys_mm.enableEccProtection FALSE
	set_domain_assignment intel_niosv_g_0.data_manager qsys_mm.enableInstrumentation FALSE
	set_domain_assignment intel_niosv_g_0.data_manager qsys_mm.enableOutOfOrderSupport FALSE
	set_domain_assignment intel_niosv_g_0.data_manager qsys_mm.insertDefaultSlave FALSE
	set_domain_assignment intel_niosv_g_0.data_manager qsys_mm.interconnectResetSource DEFAULT
	set_domain_assignment intel_niosv_g_0.data_manager qsys_mm.interconnectType STANDARD
	set_domain_assignment intel_niosv_g_0.data_manager qsys_mm.maxAdditionalLatency 1
	set_domain_assignment intel_niosv_g_0.data_manager qsys_mm.optimizeRdFifoSize FALSE
	set_domain_assignment intel_niosv_g_0.data_manager qsys_mm.piplineType PIPELINE_STAGE
	set_domain_assignment intel_niosv_g_0.data_manager qsys_mm.responseFifoType REGISTER_BASED
	set_domain_assignment intel_niosv_g_0.data_manager qsys_mm.syncResets TRUE
	set_domain_assignment intel_niosv_g_0.data_manager qsys_mm.widthAdapterImplementation GENERIC_CONVERTER

	# set the the module properties
	set_module_property BONUS_DATA {<?xml version="1.0" encoding="UTF-8"?>
<bonusData>
 <element __value="clock_in">
  <datum __value="_sortIndex" value="0" type="int" />
 </element>
 <element __value="custom_pe_2_0">
  <datum __value="_sortIndex" value="6" type="int" />
 </element>
 <element __value="intel_niosv_g_0">
  <datum __value="_sortIndex" value="2" type="int" />
 </element>
 <element __value="intel_niosv_g_0.dm_agent">
  <datum __value="baseAddress" value="1048576" type="String" />
 </element>
 <element __value="intel_niosv_g_0.timer_sw_agent">
  <datum __value="baseAddress" value="1114112" type="String" />
 </element>
 <element __value="jtag_uart_0">
  <datum __value="_sortIndex" value="4" type="int" />
 </element>
 <element __value="jtag_uart_0.avalon_jtag_slave">
  <datum __value="baseAddress" value="1114176" type="String" />
 </element>
 <element __value="onchip_memory2_0">
  <datum __value="_sortIndex" value="3" type="int" />
 </element>
 <element __value="onchip_memory2_0.s1">
  <datum __value="baseAddress" value="0" type="String" />
 </element>
 <element __value="reset_in">
  <datum __value="_sortIndex" value="1" type="int" />
 </element>
 <element __value="sys_custom_pe_1_0">
  <datum __value="_sortIndex" value="5" type="int" />
 </element>
</bonusData>
}
	set_module_property FILE {sys.qsys}
	set_module_property GENERATION_ID {0x00000000}
	set_module_property NAME {sys}

	# save the system
	sync_sysinfo_parameters
	save_system sys
}

proc do_set_exported_interface_sysinfo_parameters {} {
}

# create all the systems, from bottom up
do_create_sys

# set system info parameters on exported interface, from bottom up
do_set_exported_interface_sysinfo_parameters
