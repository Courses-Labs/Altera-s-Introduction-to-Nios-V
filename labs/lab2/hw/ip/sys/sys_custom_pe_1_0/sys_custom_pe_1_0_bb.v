module sys_custom_pe_1_0 (
		input  wire [31:0] alu_result, // niosv_custom_instruction_subordinate.alu_result
		input  wire        clk,        //                                     .clk
		input  wire [31:0] ctrl,       //                                     .ctrl
		input  wire [31:0] data0,      //                                     .data0
		input  wire [31:0] data1,      //                                     .data1
		output wire        done,       //                                     .done
		input  wire        enable,     //                                     .enable
		input  wire        reset,      //                                     .reset
		output wire [31:0] result      //                                     .result
	);
endmodule

