module uart_tx(
    input clk, reset, tx_start,baud_tick,
    input [7:0]din,
    output reg tx, tx_busy
);
  parameter integer IDLE = 2'b00;
  parameter integer START = 2'b01;
  parameter integer DATA = 2'b10;
  parameter integer STOP = 2'b11;
  reg [1:0] state;
  reg [7:0] shift_reg;
  reg [3:0] bit_count;
//sequantial logic
always @(posedge clk or posedge reset)
    begin
      if(reset)
        begin
            state <= IDLE;
            shift_reg <= 8'b0;
            bit_count <= 4'b0;
        end
      else
        begin
          case (state)
              IDLE : 
                begin
                  if(tx_start)
                    begin
                      shift_reg <= din;
                      bit_count <= 0;
                      state <= START;
                    end
                end
              START : 
                begin
                    if(baud_tick)
                    begin
                      state <= DATA;
                    end
                end
              DATA : 
                begin
                  if(baud_tick)
                    begin
                        shift_reg <= shift_reg >>1;
                      if(bit_count == 7)
                        begin
                          state <= STOP;
                            bit_count <= 0;
                        end
                      else 
                        begin
                          bit_count <= bit_count +1;
                        end
                    end
                end
              STOP : 
                begin
                  if(baud_tick)
                    begin
                      state <= IDLE;
                    end
                end
              default : 
                begin
                  state <= IDLE;
                end
          endcase
        end
    end
//combinational logic
always @(*)
    begin
        case(state)
                IDLE : 
                  begin
                      tx = 1'b1;
                      tx_busy = 1'b0;
                  end
                START : 
                  begin
                      tx = 1'b0;
                      tx_busy = 1'b1;
                  end
                DATA : 
                  begin
                      tx = shift_reg[0];
                      tx_busy = 1'b1;
                  end
                STOP : 
                  begin
                     tx = 1'b1;
                     tx_busy = 1'b1;
                  end
                default : 
                  begin
                      tx = 1'b1;
                      tx_busy = 1'b0;
                  end
          endcase
     end
endmodule
