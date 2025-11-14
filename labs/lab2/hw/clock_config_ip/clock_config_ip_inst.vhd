	component clock_config_ip is
		port (
			clkout : out std_logic   -- clk
		);
	end component clock_config_ip;

	u0 : component clock_config_ip
		port map (
			clkout => CONNECTED_TO_clkout  -- clkout.clk
		);

