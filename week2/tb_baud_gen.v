module tb_baud_gen();
  	reg clk, reset;
  	wire tick;
  	wire tick_9600;
  	wire tick_115200;
baud_gen #(.DIVISOR (5208))DUT_9600 (
	.clk(clk),
	.reset(reset),
	.tick(tick_9600)
	);
baud_gen #(.DIVISOR(434)) DUT_115200 (
	.clk(clk),
	.reset(reset),
	.tick(tick_115200)
	);
always 
	begin
	clk = 1;
	#1;
	clk = ~clk;
	#1;
	end 
initial begin
	reset = 1'b1;
	#20;
	reset = 1'b0;
	end
endmodule
