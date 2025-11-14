	sys_custom_pe_1_0 u0 (
		.alu_result (_connected_to_alu_result_), //   input,  width = 32, niosv_custom_instruction_subordinate.alu_result
		.clk        (_connected_to_clk_),        //   input,   width = 1,                                     .clk
		.ctrl       (_connected_to_ctrl_),       //   input,  width = 32,                                     .ctrl
		.data0      (_connected_to_data0_),      //   input,  width = 32,                                     .data0
		.data1      (_connected_to_data1_),      //   input,  width = 32,                                     .data1
		.done       (_connected_to_done_),       //  output,   width = 1,                                     .done
		.enable     (_connected_to_enable_),     //   input,   width = 1,                                     .enable
		.reset      (_connected_to_reset_),      //   input,   width = 1,                                     .reset
		.result     (_connected_to_result_)      //  output,  width = 32,                                     .result
	);

