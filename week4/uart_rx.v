module uart_rx ( input clk, reset, rx, output reg [7:0] data_out, output reg rx_done);
  parameter integer IDLE = 2'b00;
  parameter integer START = 2'b01;
  parameter integer DATA = 2'b10;
  parameter integer STOP = 2'b11;
  parameter integer DIVISOR = 5208;
  parameter integer HALF_BIT = DIVISOR / 2;
  
  reg [1:0] state;
  reg [7:0] shift_reg;
  reg [13:0] counter;
  reg [3:0] bit_count;
  always @ (posedge clk or posedge reset)
    begin
      if(reset)
        begin
          state <= IDLE;
          shift_reg <= 8'b0;
          counter <= 0;
          bit_count <= 0;
          data_out <= 0;
          rx_done <= 0;
        end
      else
        begin
          case (state)
            IDLE : 
              begin
                rx_done <= 0;
                if(rx == 0)
                  begin
                    counter <= 0;
                    state <= START;
                  end
              end
            START : 
              begin
                if(counter == HALF_BIT -1)
                  begin
                    counter <= 0;
                    if(rx == 0)
                      begin
                        state <= DATA;
                        bit_count <= 0;
                      end
                    else 
                      begin
                        state <= IDLE;
                      end
                  end
                else 
                  begin
                    counter <= counter +1;
                  end
              end
            DATA :
              begin
                if (counter == DIVISOR -1)
                  begin
                    counter <= 0;
                    shift_reg <= {rx,shift_reg[7:1]};
                    if(bit_count == 7)
                      begin
                        data_out <= {rx,shift_reg[7:1]};
                        bit_count <= 0;
                        state <= STOP;
                      end
                    else 
                      begin
                        bit_count <= bit_count + 1;
                      end
                  end
                else 
                  begin
                    counter <= counter + 1;
                  end
              end
            STOP : 
              begin
                if(counter == DIVISOR -1)
                  begin
                    counter <= 0;
                    if(rx == 1)
                      begin
                        rx_done <= 1;
                      end
                    state <= IDLE;
                  end
                else 
                  begin
                    counter <= counter +1;
                  end
              end
            default : 
              begin
                state <= IDLE;
                counter <= 0;
              end
          endcase
        end
    end

endmodule
