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

    // 32KB = 8192 words of 32-bits
    logic [31:0] ram [0:8191];

    // Initialize with your absolute path!
    initial begin
        $readmemh("C:/Gowin/Gowin_V1.9.11.03_Education_x64/IDE/bin/Documents/tang_core/src/firmware.hex", ram);
    end

    // Word align the address (divide by 4)
    logic [12:0] word_idx;
    assign word_idx = s_adr_i[14:2]; 

    always_ff @(posedge clk) begin
        if (rst) begin
            s_ack_o <= 1'b0;
            s_dat_o <= 32'h0;
        end else begin
            s_ack_o <= 1'b0;
            
            if (s_cyc_i && s_stb_i && !s_ack_o) begin
                s_ack_o <= 1'b1;
                
                if (s_we_i) begin
                    ram[word_idx] <= s_dat_i; // Strict synchronous write
                end else begin
                    s_dat_o <= ram[word_idx]; // Strict synchronous read
                end
            end
        end
    end
endmodule