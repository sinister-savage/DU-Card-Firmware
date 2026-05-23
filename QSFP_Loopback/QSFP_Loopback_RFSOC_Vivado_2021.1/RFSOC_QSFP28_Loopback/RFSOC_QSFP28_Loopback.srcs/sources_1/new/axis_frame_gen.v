`timescale 1ns / 10ps
`define DLY #1

// Replaces aurora_64b66b_0_FRAME_GEN
// Instead of generating random LFSR data, this module accepts
// upstream AXI-S 256-bit data and forwards it to the Aurora TX interface.
// Upstream is stalled via S_TREADY when Aurora is not ready or channel is down.

(* DowngradeIPIdentifiedWarnings="yes" *)
module axis_frame_gen #(
    parameter DATA_WIDTH = 256,
    parameter STRB_WIDTH = 32
)(
    // ---- Upstream AXI-S input (from your previous module) ----
    input  wire [DATA_WIDTH-1:0]  S_TDATA,
    input  wire                   S_TVALID,
    output reg                    S_TREADY,
    input  wire [STRB_WIDTH-1:0]  S_TKEEP,
    input  wire                   S_TLAST,

    // ---- Aurora TX AXI-S output ----
    output reg  [DATA_WIDTH-1:0]  AXI4_S_OP_TDATA,
    output reg                    AXI4_S_OP_TVALID,
    input  wire                   AXI4_S_IP_TREADY,
    output reg  [STRB_WIDTH-1:0]  AXI4_S_OP_TKEEP,
    output reg                    AXI4_S_OP_TLAST,

    // ---- System ----
    input  wire                   CHANNEL_UP,
    input  wire                   USER_CLK,
    input  wire                   RESET
);

    wire reset_i = RESET || !CHANNEL_UP;

    always @(posedge USER_CLK) begin
        if (reset_i) begin
            AXI4_S_OP_TDATA  <= `DLY {DATA_WIDTH{1'b0}};
            AXI4_S_OP_TVALID <= `DLY 1'b0;
            AXI4_S_OP_TKEEP  <= `DLY {STRB_WIDTH{1'b0}};
            AXI4_S_OP_TLAST  <= `DLY 1'b0;
            S_TREADY         <= `DLY 1'b0;
        end else begin
            // Only accept upstream data when Aurora is ready
            S_TREADY <= `DLY AXI4_S_IP_TREADY;

            if (AXI4_S_IP_TREADY) begin
                // Forward upstream data to Aurora when both sides are valid
                if (S_TVALID) begin
                    AXI4_S_OP_TDATA  <= `DLY S_TDATA;
                    AXI4_S_OP_TKEEP  <= `DLY S_TKEEP;
                    AXI4_S_OP_TLAST  <= `DLY S_TLAST;
                    AXI4_S_OP_TVALID <= `DLY 1'b1;
                end else begin
                    // No upstream data: insert idle (TVALID low)
                    AXI4_S_OP_TVALID <= `DLY 1'b0;
                    AXI4_S_OP_TLAST  <= `DLY 1'b0;
                end
            end
        end
    end

endmodule