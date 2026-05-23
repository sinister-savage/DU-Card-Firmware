//module mock_pdcch (
//    input              clk,
//    input              resetn,
//    output reg [255:0] tdata,
//    output reg         tvalid,
//    input              tready,
//    output reg         tlast
//);

//// 128 beats x 32 bytes = 4096 bytes per packet
//reg [6:0] count;  // 0..127, 7 bits is enough

//always @(posedge clk) begin
//    if (!resetn) begin
//        count  <= 0;
//        tvalid <= 0;
//        tdata  <= 0;
//        tlast  <= 0;
//    end else begin
//        tvalid <= 1;
//        tdata  <= {256{count[0]}};

//        // tlast must be HIGH *during* beat 127, not after.
//        // Register it one cycle early so it arrives with beat 127.
//        tlast  <= (count == 126);

//        // Advance only on completed handshake
//        if (tvalid && tready) begin
//            if (count == 127)
//                count <= 0;
//            else
//                count <= count + 1;
//        end
//    end
//end

//endmodule
module mock_pdcch (
    input              clk,
    input              resetn,
    output reg [255:0] tdata,
    output reg         tvalid,
    input              tready,
    output reg         tlast
);

reg [6:0] count;  // 0..127, 128 beats per packet

always @(posedge clk) begin
    if (!resetn) begin
        count  <= 0;
        tvalid <= 0;
        tdata  <= 0;
        tlast  <= 0;
    end else begin
        tvalid <= 1;

        // Each beat contains its beat number replicated across
        // all 256 bits so every word reads the same value.
        // Beat 0 = 0x00000000...00
        // Beat 1 = 0x01010101...01
        // Beat 2 = 0x02020202...02
        // ...
        // Beat 127 = 0x7F7F7F...7F
        tdata <= {32{{1'b0, count}}};
        
        // tlast registered one cycle early so it arrives
        // asserted simultaneously WITH beat 127
        tlast  <= (count == 126);

        // Only advance on completed handshake
        if (tvalid && tready) begin
            if (count == 127)
                count <= 0;
            else
                count <= count + 1;
        end
    end
end

endmodule

