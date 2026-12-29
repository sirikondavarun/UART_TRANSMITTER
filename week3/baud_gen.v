module baud_gen # (parameter integer DIVISOR = (5208))
		(input clk, reset,
		output reg tick
		);
	reg [13:0] count;
always @ (posedge clk or posedge reset)
  begin
		if (reset) begin
			  count <= 0;
			  tick <= 0;
			  end
		else if (count == DIVISOR -1) begin
			  count <= 0;
			  tick <= 1;
			  end
		else begin
		  	count <= count +1;
		  	tick <= 0;
		  	end
	end
endmodule
