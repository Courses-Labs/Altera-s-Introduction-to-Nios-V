	component sys_custom_pe_1_0 is
		port (
			alu_result : in  std_logic_vector(31 downto 0) := (others => 'X'); -- alu_result
			clk        : in  std_logic                     := 'X';             -- clk
			ctrl       : in  std_logic_vector(31 downto 0) := (others => 'X'); -- ctrl
			data0      : in  std_logic_vector(31 downto 0) := (others => 'X'); -- data0
			data1      : in  std_logic_vector(31 downto 0) := (others => 'X'); -- data1
			done       : out std_logic;                                        -- done
			enable     : in  std_logic                     := 'X';             -- enable
			reset      : in  std_logic                     := 'X';             -- reset
			result     : out std_logic_vector(31 downto 0)                     -- result
		);
	end component sys_custom_pe_1_0;

	u0 : component sys_custom_pe_1_0
		port map (
			alu_result => CONNECTED_TO_alu_result, -- niosv_custom_instruction_subordinate.alu_result
			clk        => CONNECTED_TO_clk,        --                                     .clk
			ctrl       => CONNECTED_TO_ctrl,       --                                     .ctrl
			data0      => CONNECTED_TO_data0,      --                                     .data0
			data1      => CONNECTED_TO_data1,      --                                     .data1
			done       => CONNECTED_TO_done,       --                                     .done
			enable     => CONNECTED_TO_enable,     --                                     .enable
			reset      => CONNECTED_TO_reset,      --                                     .reset
			result     => CONNECTED_TO_result      --                                     .result
		);

