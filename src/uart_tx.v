// uart_tx — simple 8N1 transmitter


module uart_tx
  #(
    parameter clk_freq_hz = 100 * 1000000,  // 100 MHz default
    parameter baud_rate   = 115200)
  (
   input  wire       i_clk,
   input  wire       i_rst,
   input  wire [7:0] i_data,
   input  wire       i_valid,
   output reg        o_ready,
   output wire       o_uart_tx
  );

   // how many clocks fit in one baud period
   localparam START_VALUE = clk_freq_hz / baud_rate;
   localparam WIDTH = $clog2(START_VALUE);

   reg [WIDTH:0] cnt;  // counts down; MSB going high = baud tick

   // shift register holds the full frame: { stop=1, data, start=0 }
   // when it drains to zero the line goes idle (high)
   reg [9:0] data;

   assign o_uart_tx = data[0] | !(|data);

   always @(posedge i_clk) begin
      if (i_rst) begin
         cnt  <= {(WIDTH+1){1'b0}};
         data <= 10'h0;

      end else begin

         // go ready once the shift register empties and the baud tick fires
         if (cnt[WIDTH] & !(|data))
            o_ready <= 1'b1;
         else if (i_valid & o_ready)
            o_ready <= 1'b0;

         // reload the baud counter at each tick or on a new byte
         if (o_ready | cnt[WIDTH])
            cnt <= {1'b0, START_VALUE[WIDTH-1:0]};
         else
            cnt <= cnt - 1;

         // shift one bit out per tick; latch new byte when accepted
         if (cnt[WIDTH])
            data <= {1'b0, data[9:1]};
         else if (i_valid & o_ready)
            data <= {1'b1, i_data, 1'b0};  // frame it: stop | data | start

      end
   end

endmodule
