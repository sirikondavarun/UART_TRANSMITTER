module uart_system (
    input clk,
    input reset,
    input tx_start,
    input [7:0] din,
    output tx,
    output tx_busy
);

    wire baud_tick;

    baud_gen #(.DIVISOR(5208)) baud_inst (
        .clk(clk),
        .reset(reset),
        .tick(baud_tick)
    );

    uart_tx tx_inst (
        .clk(clk),
        .reset(reset),
        .tx_start(tx_start),
        .baud_tick(baud_tick),
        .din(din),
        .tx(tx),
        .tx_busy(tx_busy)
    );

endmodule
