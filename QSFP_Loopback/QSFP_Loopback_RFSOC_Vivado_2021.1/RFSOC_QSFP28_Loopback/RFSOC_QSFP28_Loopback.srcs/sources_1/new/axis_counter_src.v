`timescale 1ns / 10ps
`define DLY #1

module axis_counter_src #(
    parameter DATA_WIDTH = 256,
    parameter STRB_WIDTH = 32,
    parameter FRAME_LEN  = 8
)(
    output reg  [DATA_WIDTH-1:0]  M_TDATA,
    output reg                    M_TVALID,
    input  wire                   M_TREADY,
    output reg  [STRB_WIDTH-1:0]  M_TKEEP,
    output reg                    M_TLAST,

    input  wire [DATA_WIDTH-1:0]  S_TDATA,
    input  wire                   S_TVALID,
    output wire                   S_TREADY,
    input  wire [STRB_WIDTH-1:0]  S_TKEEP,
    input  wire                   S_TLAST,

    output reg  [7:0]             LOOP_ERR_COUNT,
    output reg  [7:0]             LAST_ERR_COUNT,
    output reg  [DATA_WIDTH-1:0]  LAST_BAD_RX,
    output reg  [DATA_WIDTH-1:0]  LAST_BAD_EXPECTED,
    output wire                   COUNTER_ERROR_LED,

    input  wire                   CHANNEL_UP,
    input  wire                   USER_CLK,
    input  wire                   RESET
);

    wire reset_i = RESET || !CHANNEL_UP;

    // ------------------------------------------------------------------
    // TX side
    // ------------------------------------------------------------------
    reg [DATA_WIDTH-1:0]        tx_counter;
    reg [$clog2(FRAME_LEN)-1:0] tx_beat_cnt;

    always @(posedge USER_CLK) begin
        if (reset_i) begin
            tx_counter  <= `DLY {DATA_WIDTH{1'b0}};
            tx_beat_cnt <= `DLY {$clog2(FRAME_LEN){1'b0}};
            M_TDATA     <= `DLY {DATA_WIDTH{1'b0}};
            M_TVALID    <= `DLY 1'b0;
            M_TKEEP     <= `DLY {STRB_WIDTH{1'b1}};
            M_TLAST     <= `DLY 1'b0;
        end else begin
            M_TVALID <= `DLY 1'b1;
            M_TKEEP  <= `DLY {STRB_WIDTH{1'b1}};

            if (M_TREADY) begin
                M_TDATA    <= `DLY tx_counter;
                tx_counter <= `DLY tx_counter + 1;

                if (tx_beat_cnt == FRAME_LEN - 1) begin
                    M_TLAST     <= `DLY 1'b1;
                    tx_beat_cnt <= `DLY {$clog2(FRAME_LEN){1'b0}};
                end else begin
                    M_TLAST     <= `DLY 1'b0;
                    tx_beat_cnt <= `DLY tx_beat_cnt + 1;
                end
            end
        end
    end

    // ------------------------------------------------------------------
    // RX side
    // ------------------------------------------------------------------
    assign S_TREADY = 1'b1;

    reg [DATA_WIDTH-1:0]        rx_expected;
    reg [$clog2(FRAME_LEN)-1:0] rx_beat_cnt;
    reg                         rx_synced;
    reg [3:0]                   sync_settle_cnt;

    wire rx_beat_valid = S_TVALID; // S_TREADY is always 1

    wire expected_last = (rx_beat_cnt == FRAME_LEN - 1);

    // Only flag errors after settle window has passed
    wire settled = (sync_settle_cnt == 4'd8);

    wire data_mismatch = rx_beat_valid && rx_synced && settled &&
                         (S_TDATA != rx_expected);

    wire last_mismatch = rx_beat_valid && rx_synced && settled &&
                         (S_TLAST != expected_last);
                         
    assign COUNTER_ERROR_LED = (LOOP_ERR_COUNT > 8'd0) || (LAST_ERR_COUNT > 8'd0);

    always @(posedge USER_CLK) begin
        if (reset_i) begin
            rx_expected      <= `DLY {DATA_WIDTH{1'b0}};
            rx_beat_cnt      <= `DLY {$clog2(FRAME_LEN){1'b0}};
            rx_synced        <= `DLY 1'b0;
            sync_settle_cnt  <= `DLY 4'd0;
            LOOP_ERR_COUNT   <= `DLY 8'b0;
            LAST_ERR_COUNT   <= `DLY 8'b0;
            LAST_BAD_RX      <= `DLY {DATA_WIDTH{1'b0}};
            LAST_BAD_EXPECTED<= `DLY {DATA_WIDTH{1'b0}};

        end else if (rx_beat_valid) begin

            if (!rx_synced) begin
                // Wait for first TLAST to align to frame boundary
                if (S_TLAST) begin
                    rx_synced       <= `DLY 1'b1;
                    rx_expected     <= `DLY S_TDATA + 1;  // next expected word
                    rx_beat_cnt     <= `DLY 1;            // next beat is beat 1
                    sync_settle_cnt <= `DLY 4'd0;
                end

            end else begin
                // Advance settle counter for one full frame after sync
                if (!settled)
                    sync_settle_cnt <= `DLY sync_settle_cnt + 1;

                // Advance expected counter every beat
                rx_expected <= `DLY rx_expected + 1;

                // Track beat position, wrap on TLAST
                if (S_TLAST)
                    rx_beat_cnt <= `DLY {$clog2(FRAME_LEN){1'b0}};
                else
                    rx_beat_cnt <= `DLY rx_beat_cnt + 1;

                // Data mismatch error (only after settle)
                if (data_mismatch) begin
                    LAST_BAD_RX       <= `DLY S_TDATA;
                    LAST_BAD_EXPECTED <= `DLY rx_expected;
                    if (!(&LOOP_ERR_COUNT))
                        LOOP_ERR_COUNT <= `DLY LOOP_ERR_COUNT + 1;
                end

                // TLAST framing error (only after settle)
                if (last_mismatch) begin
                    if (!(&LAST_ERR_COUNT))
                        LAST_ERR_COUNT <= `DLY LAST_ERR_COUNT + 1;
                end
            end
        end
    end

endmodule