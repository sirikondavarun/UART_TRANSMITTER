module uart_system (
    input clk,
    input reset,
    input tx_start,
    input [7:0] din,
    output [7:0] data_out,
    output rx_done,
    output tx,
    output tx_busy
);

    wire baud_tick;
//baud_gen
    baud_gen #(.DIVISOR(5208)) baud_inst (
        .clk(clk),
        .reset(reset),
        .tick(baud_tick)
    );
//uart_tx
    uart_tx tx_inst (
        .clk(clk),
        .reset(reset),
        .tx_start(tx_start),
        .baud_tick(baud_tick),
        .din(din),
        .tx(tx),
        .tx_busy(tx_busy)
    );
//uart_rx
	uart_rx rx_inst(
		.clk(clk),
		.reset(reset),
		.rx(tx),
		.data_out(data_out),
		.rx_done(rx_done)
		);
endmodule
