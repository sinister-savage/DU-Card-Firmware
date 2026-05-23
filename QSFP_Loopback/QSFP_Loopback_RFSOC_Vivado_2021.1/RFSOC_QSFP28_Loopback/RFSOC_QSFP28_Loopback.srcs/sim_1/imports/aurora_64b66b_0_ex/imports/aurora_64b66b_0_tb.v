`timescale 1 ns / 1 ps

module aurora_64b66b_0_TB;

//*************************Parameter Declarations**************************
   parameter          TIME_UNIT       = 1;
   parameter          USR_CLK_PCOUNT  = 210;
   parameter          USER_CLK_PERIOD = 6.206*TIME_UNIT;
   parameter          SIM_MAX_TIME    = 99999999*TIME_UNIT;
   parameter          HALF_SIM_MAX_TIME = SIM_MAX_TIME/2;
   parameter          CLK_WIZ_PERIOD  = 5*TIME_UNIT;
   parameter          CLOCKPERIOD_1   = 6.400*TIME_UNIT;
   parameter          CLOCKPERIOD_2   = 6.400*TIME_UNIT;
   parameter          INIT_CLOCKPERIOD_1 = 6.400*TIME_UNIT;
   parameter          INIT_CLOCKPERIOD_2 = 6.400*TIME_UNIT;

//************************Internal Register Declarations*****************************
   reg                reference_clk_1_n_r;
   reg                reference_clk_2_n_r;
   reg                init_clk_1_n_r;
   reg                init_clk_2_n_r;
   reg                init_clk_1_r;
   reg                init_clk_2_r;
   wire               init_clk_1;
   wire               init_clk_2;

   reg                gsr_r;
   reg                gts_r;
   reg                reset_i;
   reg                pma_init_r;
   reg                gsr_done;

//********************************Wire Declarations**********************************
   wire               reference_clk_1_p_r;
   wire               reference_clk_2_p_r;
   wire               init_clk_1_p_r;
   wire               init_clk_2_p_r;

   // DUT1
   wire               hard_err_1_i;
   wire               soft_err_1_i;
   wire               channel_up_1_i;
   wire    [0:3]      lane_up_1_i;
   wire    [0:3]      rxp_1_i;
   wire    [0:3]      rxn_1_i;
   wire    [0:3]      txp_1_i;
   wire    [0:3]      txn_1_i;
   wire    [0:7]      data_err_count_1_o;
   wire               counter_error_led_1_o;   // LED wire DUT1

   // DUT2
   wire               hard_err_2_i;
   wire               soft_err_2_i;
   wire               channel_up_2_i;
   wire    [0:3]      lane_up_2_i;
   wire    [0:3]      rxp_2_i;
   wire    [0:3]      rxn_2_i;
   wire    [0:3]      txp_2_i;
   wire    [0:3]      txn_2_i;
   wire    [0:7]      data_err_count_2_o;
   wire               counter_error_led_2_o;   // LED wire DUT2

   reg                flag_rxtvalid1 = 1'b0;
   reg                flag_rxtvalid2 = 1'b0;
   reg                channel_up1    = 1'b0;
   reg                channel_up2    = 1'b0;

//*********************************Main Body of Code**********************************

   wire               tied_to_ground_i = 1'b0;

   // GTX Serial loopback connections
   assign rxn_1_i = txn_2_i;
   assign rxp_1_i = txp_2_i;
   assign rxn_2_i = txn_1_i;
   assign rxp_2_i = txp_1_i;

   // Global reset sequence
   initial begin
      gts_r      = 1'b0;
      gsr_r      = 1'b1;
      gsr_done   = 1'b0;
      pma_init_r = 1'b1;
      reset_i    = 1'b1;
      repeat(160) @(posedge init_clk_1_n_r);
      gsr_r      = 1'b0;
      gsr_done   = 1'b1;
      pma_init_r = 1'b0;
      #(60*TIME_UNIT) reset_i = 1'b0;
   end

   // Clocks
   initial reference_clk_1_n_r = 1'b0;
   always #(CLOCKPERIOD_1/2) reference_clk_1_n_r = !reference_clk_1_n_r;
   assign reference_clk_1_p_r = !reference_clk_1_n_r;

   initial reference_clk_2_n_r = 1'b0;
   always #(CLOCKPERIOD_2/2) reference_clk_2_n_r = !reference_clk_2_n_r;
   assign reference_clk_2_p_r = !reference_clk_2_n_r;

   initial init_clk_1_n_r = 1'b0;
   always #(INIT_CLOCKPERIOD_1/2) init_clk_1_n_r = !init_clk_1_n_r;
   assign init_clk_1_p_r = !init_clk_1_n_r;
   initial init_clk_1_r = 1'b0;
   always #(INIT_CLOCKPERIOD_1/2) init_clk_1_r = !init_clk_1_r;
   assign init_clk_1 = !init_clk_1_r;

   initial init_clk_2_n_r = 1'b0;
   always #(INIT_CLOCKPERIOD_2/2) init_clk_2_n_r = !init_clk_2_n_r;
   assign init_clk_2_p_r = !init_clk_2_n_r;
   initial init_clk_2_r = 1'b0;
   always #(INIT_CLOCKPERIOD_2/2) init_clk_2_r = !init_clk_2_r;
   assign init_clk_2 = !init_clk_2_r;

   // DUT1
   aurora_64b66b_0_exdes aurora_example_1_i (
      .RESET              (reset_i),
      .HARD_ERR           (hard_err_1_i),
      .SOFT_ERR           (soft_err_1_i),
      .LANE_UP            (lane_up_1_i),
      .CHANNEL_UP         (channel_up_1_i),
      .INIT_CLK_P         (init_clk_1_p_r),
      .INIT_CLK_N         (init_clk_1_n_r),
      .PMA_INIT           (pma_init_r),
      .GTYQ0_P            (reference_clk_1_p_r),
      .GTYQ0_N            (reference_clk_1_n_r),
      .RXP                (rxp_1_i),
      .RXN                (rxn_1_i),
      .TXP                (txp_1_i),
      .TXN                (txn_1_i),
      .DATA_ERR_COUNT     (data_err_count_1_o),
      .COUNTER_ERROR_LED  (counter_error_led_1_o)
   );

   // DUT2
   aurora_64b66b_0_exdes aurora_example_2_i (
      .RESET              (reset_i),
      .HARD_ERR           (hard_err_2_i),
      .SOFT_ERR           (soft_err_2_i),
      .LANE_UP            (lane_up_2_i),
      .CHANNEL_UP         (channel_up_2_i),
      .INIT_CLK_P         (init_clk_2_p_r),
      .INIT_CLK_N         (init_clk_2_n_r),
      .PMA_INIT           (pma_init_r),
      .GTYQ0_P            (reference_clk_2_p_r),
      .GTYQ0_N            (reference_clk_2_n_r),
      .RXP                (rxp_2_i),
      .RXN                (rxn_2_i),
      .TXP                (txp_2_i),
      .TXN                (txn_2_i),
      .DATA_ERR_COUNT     (data_err_count_2_o),
      .COUNTER_ERROR_LED  (counter_error_led_2_o)
   );

   always @(posedge aurora_example_1_i.rx_tvalid_r)
      flag_rxtvalid1 = 1'b1;

   always @(posedge aurora_example_2_i.rx_tvalid_r)
      flag_rxtvalid2 = 1'b1;

   // Main checker - uses LED signals instead of individual error counts
   always @(posedge channel_up_1_i  or posedge channel_up_2_i  or
            posedge counter_error_led_1_o or posedge counter_error_led_2_o or
            posedge data_err_count_1_o    or posedge data_err_count_2_o)
   begin
      if (channel_up_1_i && !channel_up1) begin
         $display("\n## aurora_64b66b_0_TB : @Time : %0t CHANNEL_UP asserted DUT1\n", $time);
         channel_up1 = 1'b1;
      end

      if (channel_up_2_i && !channel_up2) begin
         $display("\n## aurora_64b66b_0_TB : @Time : %0t CHANNEL_UP asserted DUT2\n", $time);
         channel_up2 = 1'b1;
      end

      // Any error LED high = failure
      if (counter_error_led_1_o || counter_error_led_2_o ||
          (data_err_count_1_o > 8'd0) || (data_err_count_2_o > 8'd0)) begin
         $display("\n## aurora_64b66b_0_TB : @Time : %0t ERROR : Test Fail", $time);
         $display("   data_err_1=%0d  data_err_2=%0d", data_err_count_1_o, data_err_count_2_o);
         $display("   counter_error_led_1=%b  counter_error_led_2=%b\n",
                  counter_error_led_1_o, counter_error_led_2_o);
         #(2100*TIME_UNIT) $finish;
      end

      if (channel_up_1_i && channel_up_2_i) begin
         #(USR_CLK_PCOUNT*USER_CLK_PERIOD);
         if (!((|data_err_count_1_o) | (|data_err_count_2_o) |
               counter_error_led_1_o | counter_error_led_2_o)) begin
            if (flag_rxtvalid1 && flag_rxtvalid2)
               $display("\n## aurora_64b66b_0_TB : @Time : %0t Test Completed Successfully\n", $time);
            else
               $display("\n## aurora_64b66b_0_TB : @Time : %0t Test Completed; no transactions\n", $time);
            $finish;
         end else begin
            $display("\n## aurora_64b66b_0_TB : @Time : %0t Test Fail\n", $time);
            $finish;
         end
      end
   end

   // Max time watchdog
   initial begin
      repeat(30) #(SIM_MAX_TIME);
      #(SIM_MAX_TIME)
      $display("\n aurora_64b66b_0_TB : @Time : %0t ERROR : Reached max simulation time\n", $time);
      $display(" channel_up_2_i:%0h  channel_up_1_i:%0h  lane_up_2_i:%0h  lane_up_1_i:%0h",
               channel_up_2_i, channel_up_1_i, lane_up_2_i, lane_up_1_i);
      $finish;
   end

   initial begin
      repeat(30) #(HALF_SIM_MAX_TIME);
      #(HALF_SIM_MAX_TIME)
      $display("\n aurora_64b66b_0_TB : @Time : %0t WARNING : Reached half of max simulation time\n", $time);
      $display(" channel_up_2_i:%0h  channel_up_1_i:%0h  lane_up_2_i:%0h  lane_up_1_i:%0h",
               channel_up_2_i, channel_up_1_i, lane_up_2_i, lane_up_1_i);
   end

endmodule