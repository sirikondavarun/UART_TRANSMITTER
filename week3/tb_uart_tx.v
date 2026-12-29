module tb_uart_tx;

    // 1. Testbench signals
    reg clk;
    reg reset;
    reg tx_start;
    reg [7:0] din;

    wire tx;
    wire tx_busy;

    // 2. Timing parameters
    parameter CLK_PERIOD = 20;
    parameter DIVISOR = 5208;
    parameter BIT_PERIOD = CLK_PERIOD * DIVISOR;

    // 3. Received data storage
    reg [39:0] received_text;
    reg [7:0] rx_byte;

    integer i;
    integer frame;
    integer errors;

    // 4. Instantiate the UART system
    uart_system uut (
        .clk(clk),
        .reset(reset),
        .tx_start(tx_start),
        .din(din),
        .tx(tx),
        .tx_busy(tx_busy)
    );

    // 5. Clock generation
    always #(CLK_PERIOD/2)
        clk = ~clk;


    // 6. Task to send one byte
    task send_byte;
        input [7:0] data;

        begin
            @(negedge clk);

            // Wait until transmitter becomes idle
            while (tx_busy !== 1'b0)
                @(negedge clk);

            din = data;
            tx_start = 1'b1;

            @(negedge clk);
            tx_start = 1'b0;
        end
    endtask


    // 7. Transmitter
    initial
    begin
        clk = 0;
        reset = 1;
        tx_start = 0;
        din = 0;

        #100;
        reset = 0;

        // Synchronize first transmission with baud tick
        wait(uut.baud_tick == 1'b1);

        $display("--------------------------------");
        $display("UART TRANSMITTER TEST STARTED");
        $display("--------------------------------");

        send_byte("H");
        send_byte("E");
        send_byte("L");
        send_byte("L");
        send_byte("O");

        $display("All five bytes submitted.");
    end


    // 8. UART receiver
    initial
    begin
        received_text = 40'b0;
        errors = 0;

        wait(reset == 0);

        for (frame = 0; frame < 5; frame = frame + 1)
        begin
            // Detect START bit falling edge
            @(negedge tx);

            // Sample START bit at its center
            #(BIT_PERIOD/2);

            if (tx !== 1'b0)
            begin
                $display("ERROR: Invalid START bit in frame %0d", frame);
                errors = errors + 1;
            end

            // Receive 8 data bits, LSB first
            for (i = 0; i < 8; i = i + 1)
            begin
                #(BIT_PERIOD);
                rx_byte[i] = tx;
            end

            // Check STOP bit at its center
            #(BIT_PERIOD);

            if (tx !== 1'b1)
            begin
                $display("ERROR: Invalid STOP bit in frame %0d", frame);
                errors = errors + 1;
            end

            // Store received character in correct order
            received_text[8*(4-frame) +: 8] = rx_byte;

            // Wait for the end of the STOP bit
            #(BIT_PERIOD/2);
        end

        // Print complete received string
        $display("");
        $display("--------------------------------");
        $display("Received string: %s", received_text);
        $display("--------------------------------");

        if (received_text == "HELLO" && errors == 0)
            $display("PASS: UART transmission successful.");
        else
            $display("FAIL: UART transmission errors = %0d", errors);

        $display("UART RECEPTION COMPLETED");

        #100;
        $finish;
    end

endmodule
