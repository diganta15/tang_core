module wb_bram_32k (
    input  logic        clk,
    input  logic        rst,

    input  logic        s_cyc_i,
    input  logic        s_stb_i,
    input  logic        s_we_i,
    input  logic [31:0] s_adr_i,
    input  logic [31:0] s_dat_i,
    output logic [31:0] s_dat_o,
    output logic        s_ack_o
);

    // 32 KB = 32,768 bytes = 8,192 words (32-bit)
    logic [31:0] ram [0:8191];

    // Address Decoding:
    // Bits [1:0] are byte offsets.
    // Bits [14:2] give the 13-bit index needed to address 8,192 words.
    logic [12:0] word_idx;
    assign word_idx = s_adr_i[14:2];

    always_ff @(posedge clk) begin
        if (rst) begin
            s_ack_o <= 1'b0;
            s_dat_o <= 32'h00000000;
        end else begin
            s_ack_o <= 1'b0;
            if (s_cyc_i && s_stb_i && !s_ack_o) begin
                if (s_we_i) begin
                    ram[word_idx] <= s_dat_i;
                end 
                s_dat_o <= s_we_i ? s_dat_i : ram[word_idx];
                s_ack_o <= 1'b1;
            end
        end
    end

    // Load the 32KB memory with our compiled program
    initial begin
        $readmemh("src/firmware.hex", ram);
    end

endmodule