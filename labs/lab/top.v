module top(input clk);

    wire sys_reset;
    wire po_reset;
    wire issp_reset;

    altsource_probe #(
        .probe_width(0),
        .source_width(1),
        .source_initial_value("0")
    ) issp_inst (
        .source(issp_reset)
    );

    power_on_reset reset_gen(.clk(clk), .reset(po_reset));

    assign sys_reset = po_reset | issp_reset;

    sys u0(.clk_clk(clk), .reset_reset(sys_reset));

endmodule

module power_on_reset #(
    parameter POR_COUNT = 20	// MUST BE 2 or greater
) (
    input  wire  clk,
    output wire  reset
);

    wire sync_dout;
    altera_std_synchronizer #(
        .depth (POR_COUNT)
    ) power_on_reset_std_sync_inst (
        .clk     (clk),
        .reset_n (1'b1),
        .din     (1'b1),
        .dout    (sync_dout)
    );

    reg output_reg;
    initial begin
        output_reg <= 1'b0;
    end

    always @ (posedge clk) begin
        output_reg <= sync_dout;
    end

    assign reset = ~output_reg;

endmodule
