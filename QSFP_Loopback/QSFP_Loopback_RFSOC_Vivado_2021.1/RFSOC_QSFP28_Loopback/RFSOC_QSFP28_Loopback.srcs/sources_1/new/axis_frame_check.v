`timescale 1ns / 10ps
`define DLY #1

// Replaces aurora_64b66b_0_FRAME_CHECK
// Receives data from Aurora RX and outputs it as AXI-S downstream.
// Also counts frames with unexpected TKEEP (not all-ones on non-TLAST beats)
// as a basic sanity error counter. Replace/extend error logic as needed.

(* DowngradeIPIdentifiedWarnings="yes" *)
module axis_frame_check #(
    parameter DATA_WIDTH = 256,
    parameter STRB_WIDTH = 32
)(
    // ---- Aurora RX AXI-S input ----
    input  wire [DATA_WIDTH-1:0]  AXI4_S_IP_TX_TDATA,
    input  wire                   AXI4_S_IP_TX_TVALID,
    input  wire [STRB_WIDTH-1:0]  AXI4_S_IP_TX_TKEEP,
    input  wire                   AXI4_S_IP_TX_TLAST,
    output wire                   AXI4_S_IP_TX_TREADY, // Aurora RX has no backpressure - tie high

    // ---- Downstream AXI-S output (to your next module) ----
    output reg  [DATA_WIDTH-1:0]  M_TDATA,
    output reg                    M_TVALID,
    input  wire                   M_TREADY,
    output reg  [STRB_WIDTH-1:0]  M_TKEEP,
    output reg                    M_TLAST,

    // ---- Error counter output ----
    output reg  [7:0]             DATA_ERR_COUNT,

    // ---- System ----
    input  wire                   CHANNEL_UP,
    input  wire                   USER_CLK,
    input  wire                   RESET
);

    // Aurora RX does not support backpressure - always ready
    assign AXI4_S_IP_TX_TREADY = 1'b1;

    wire reset_i  = RESET || !CHANNEL_UP;

    // ------------------------------------------------------------------
    // Pass-through: register RX data and push downstream
    // Note: if M_TREADY is deasserted you may drop beats - add a FIFO
    // here if your downstream module can apply backpressure.
    // ------------------------------------------------------------------
//    always @(posedge USER_CLK) begin
//        if (reset_i) begin
//            M_TDATA  <= `DLY {DATA_WIDTH{1'b0}};
//            M_TVALID <= `DLY 1'b0;
//            M_TKEEP  <= `DLY {STRB_WIDTH{1'b0}};
//            M_TLAST  <= `DLY 1'b0;
//        end else begin
//            M_TDATA  <= `DLY AXI4_S_IP_TX_TDATA;
//            M_TVALID <= `DLY AXI4_S_IP_TX_TVALID;
//            M_TKEEP  <= `DLY AXI4_S_IP_TX_TKEEP;
//            M_TLAST  <= `DLY AXI4_S_IP_TX_TLAST;
//        end
//    end

always @(posedge USER_CLK) begin
    if (reset_i) begin
        M_TDATA  <= `DLY 0;
        M_TVALID <= `DLY 0;
        M_TKEEP  <= `DLY 0;
        M_TLAST  <= `DLY 0;
    end else begin
        // Accept new data only if:
        // 1. downstream is ready
        // 2. OR we are currently empty
        if (M_TREADY || !M_TVALID) begin
            M_TDATA  <= `DLY AXI4_S_IP_TX_TDATA;
            M_TVALID <= `DLY AXI4_S_IP_TX_TVALID;
            M_TKEEP  <= `DLY AXI4_S_IP_TX_TKEEP;
            M_TLAST  <= `DLY AXI4_S_IP_TX_TLAST;
        end
        // else: HOLD current data (do nothing)
    end
end

    // ------------------------------------------------------------------
    // Error detection: flag beats that are valid, not TLAST, but have
    // partial TKEEP (unexpected partial word mid-frame)
    // ------------------------------------------------------------------
    wire keep_err = AXI4_S_IP_TX_TVALID &&
                    !AXI4_S_IP_TX_TLAST  &&
                    (AXI4_S_IP_TX_TKEEP != {STRB_WIDTH{1'b1}});

    always @(posedge USER_CLK) begin
        if (RESET || !CHANNEL_UP) begin
            DATA_ERR_COUNT <= `DLY 8'b0;
        end else if (&DATA_ERR_COUNT) begin
            DATA_ERR_COUNT <= `DLY DATA_ERR_COUNT; // saturate
        end else if (keep_err) begin
            DATA_ERR_COUNT <= `DLY DATA_ERR_COUNT + 1;
        end
    end

endmodule