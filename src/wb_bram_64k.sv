module wb_bram_64k (
    input  logic        clk,
    input  logic        rst,

    // ==========================================
    // Wishbone Slave Interface (From Arbiter)
    // ==========================================
    input  logic        s_cyc_i,
    input  logic        s_stb_i,
    input  logic        s_we_i,
    input  logic [31:0] s_adr_i,
    input  logic [31:0] s_dat_i,
    output logic [31:0] s_dat_o,
    output logic        s_ack_o
);

    // 64 KB = 65,536 bytes.
    // Wishbone deals in 32-bit (4-byte) words -> 16,384 words.
    logic [31:0] ram [0:16383];

    // Address Decoding:
    // Bits [1:0] are byte offsets (ignored for word alignment).
    // Bits [15:2] give the 14-bit index needed to address 16,384 words.
    logic [13:0] word_idx;
    assign word_idx = s_adr_i[15:2];

    always_ff @(posedge clk) begin
        if (rst) begin
            s_ack_o <= 1'b0;
            s_dat_o <= 32'h00000000;
        end else begin
            // Default to dropping the ACK
            s_ack_o <= 1'b0;

            // If the Arbiter is actively requesting a valid transaction...
            if (s_cyc_i && s_stb_i && !s_ack_o) begin
                
                // Handle Write
                if (s_we_i) begin
                    ram[word_idx] <= s_dat_i;
                end 
                
                // Handle Read (and output newly written data if writing)
                s_dat_o <= s_we_i ? s_dat_i : ram[word_idx];
                
                // Instantly assert ACK
                s_ack_o <= 1'b1;
            end
        end
    end

    // ==========================================
    // Firmware Preload (Optional)
    // ==========================================
    // Uncomment and provide a valid hex file path to 
    // bake your compiled software directly into the bitstream.
    //
    initial begin
       $readmemh("src/firmware.hex", ram);
    end

endmodule
