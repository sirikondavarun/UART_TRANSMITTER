module tb_uart_loopback ();
	reg clk;
	reg reset;
	reg [7:0] din;
	reg tx_start;
	wire tx;
	wire tx_busy;
	wire [7:0] data_out;
	wire rx_done;

uart_system DUT (
		.clk(clk),
		.reset(reset),
		.din(din),
		.tx_start(tx_start),
		.tx(tx),
		.tx_busy(tx_busy),
		.data_out(data_out),
		.rx_done(rx_done)
		);
initial
begin
    clk = 0;
    forever #10 clk = ~clk;
end
initial 
begin
	reset = 1;
	tx_start = 0;
	din = 0;
	#100;
	reset = 0;
end
task send_byte ( input [7:0]data);
begin
	@(negedge clk);
	din = data;
	tx_start = 1;
	@(negedge clk);
	tx_start = 0;
	wait (tx_busy == 0);
end
endtask
initial 
begin
	wait (reset == 0);
	send_byte (8'h48);
	send_byte (8'h45);
	send_byte (8'h4c);
	send_byte (8'h4c);
	send_byte (8'h4f);
end

integer received_count;
integer test_failed;
initial 
	begin
    received_count =0;
    test_failed = 0;
	end
    always @( posedge clk)
      if(rx_done)
        begin
          case(received_count)
            0 : if(data_out !== 8'h48)
		begin
              $display("FAIL : Expected H");
		 test_failed = 1;
		end
            1 : if(data_out !== 8'h45)
		begin
              $display("FAIL : Expected E");
		 test_failed = 1;
		end
            2 : if(data_out !== 8'h4c)
		begin
              $display("FAIL : Expected L");
		 test_failed = 1;
		end
            3 : if(data_out !== 8'h4c)
		begin
              $display("FAIL : Expected L");
		 test_failed = 1;
		end
            4 : if(data_out !== 8'h4f)
		begin
              $display("FAIL : Expected O");
		 test_failed = 1;
		end
	    default : 
		begin
		$display("FAIL : Unexpected extra byte");
		test_failed = 1;
		end
          endcase
          $display("Received byte %0d : %h",received_count,data_out);
          received_count = received_count +1;
        end
initial 
  begin
wait(received_count == 5);
	if(test_failed == 0)
	$display(" PASS : All five bytes received correctly");
	else
	$display(" FAIL : UART loopback Verification failed");

	$display("UART LOOPBACK TEST COMPLETED");
$finish;
  end
endmodule
