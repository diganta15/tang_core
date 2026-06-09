module top (
    input  logic clk_27m,       
    input  logic btn_rst_n,
    
    // === THE NEW OUTPUT ===
    // This physically connects to an LED on your board.
    // It proves to the synthesizer that the processor has a purpose!
    output logic led_out        
);

    // ==========================================
    // 1. System Clock and Reset
    // ==========================================
    logic clk;
    logic rst;

    assign clk = clk_27m;       
    assign rst = ~btn_rst_n;    

    // ==========================================
    // 2. Wishbone Master Arrays (Cores -> Arbiter)
    // ==========================================
    logic [3:0]       m_cyc;
    logic [3:0]       m_stb;
    logic [3:0]       m_we;
    logic [3:0][31:0] m_adr;
    logic [3:0][31:0] m_dat_w; 
    logic [3:0][31:0] m_dat_r; 
    logic [3:0]       m_ack;

    // ==========================================
    // 3. Core 0 Instantiation
    // ==========================================
    VexRiscv core0 (
        .clk                      (clk),
        .reset                    (rst),
        .timerInterrupt           (1'b0),
        .externalInterrupt        (1'b0),
        .softwareInterrupt        (1'b0),

        .iBus_cmd_valid           (m_cyc[0]),
        .iBus_cmd_ready           (m_ack[0]),
        .iBus_cmd_payload_address (m_adr[0]),
        .iBus_cmd_payload_size    (),          
        .iBus_rsp_valid           (m_ack[0]),
        .iBus_rsp_payload_data    (m_dat_r[0]),
        .iBus_rsp_payload_error   (1'b0),      

        .dBus_cmd_valid           (m_cyc[1]),
        .dBus_cmd_ready           (m_ack[1]),
        .dBus_cmd_payload_wr      (m_we[1]),
        .dBus_cmd_payload_uncached(),          
        .dBus_cmd_payload_address (m_adr[1]),
        .dBus_cmd_payload_data    (m_dat_w[1]),
        .dBus_cmd_payload_mask    (),          
        .dBus_cmd_payload_size    (),
        .dBus_cmd_payload_last    (),
        .dBus_rsp_valid           (m_ack[1]),
        .dBus_rsp_payload_last    (),
        .dBus_rsp_payload_data    (m_dat_r[1]),
        .dBus_rsp_payload_error   (1'b0)
    );

    assign m_stb[0]   = m_cyc[0];
    assign m_we[0]    = 1'b0;      
    assign m_dat_w[0] = 32'h0;
    assign m_stb[1]   = m_cyc[1];

    // ==========================================
    // 4. Core 1 Instantiation
    // ==========================================
    VexRiscv core1 (
        .clk                      (clk),
        .reset                    (rst),
        .timerInterrupt           (1'b0),
        .externalInterrupt        (1'b0),
        .softwareInterrupt        (1'b0),

        .iBus_cmd_valid           (m_cyc[2]),
        .iBus_cmd_ready           (m_ack[2]),
        .iBus_cmd_payload_address (m_adr[2]),
        .iBus_cmd_payload_size    (),
        .iBus_rsp_valid           (m_ack[2]),
        .iBus_rsp_payload_data    (m_dat_r[2]),
        .iBus_rsp_payload_error   (1'b0),

        .dBus_cmd_valid           (m_cyc[3]),
        .dBus_cmd_ready           (m_ack[3]),
        .dBus_cmd_payload_wr      (m_we[3]),
        .dBus_cmd_payload_uncached(),
        .dBus_cmd_payload_address (m_adr[3]),
        .dBus_cmd_payload_data    (m_dat_w[3]),
        .dBus_cmd_payload_mask    (),
        .dBus_cmd_payload_size    (),
        .dBus_cmd_payload_last    (),
        .dBus_rsp_valid           (m_ack[3]),
        .dBus_rsp_payload_last    (),
        .dBus_rsp_payload_data    (m_dat_r[3]),
        .dBus_rsp_payload_error   (1'b0)
    );

    assign m_stb[2]   = m_cyc[2];
    assign m_we[2]    = 1'b0;
    assign m_dat_w[2] = 32'h0;
    assign m_stb[3]   = m_cyc[3];

    // ==========================================
    // 5. Arbiter Signals
    // ==========================================
    logic        arb_cyc, arb_stb, arb_we, arb_ack;
    logic [31:0] arb_adr, arb_dat_w, arb_dat_r;

    wb_arbiter_4to1 arbiter (
        .clk     (clk),
        .rst     (rst),
        .m_cyc_i (m_cyc),
        .m_stb_i (m_stb),
        .m_we_i  (m_we),
        .m_adr_i (m_adr),
        .m_dat_i (m_dat_w),
        .m_dat_o (m_dat_r),
        .m_ack_o (m_ack),
        
        .s_cyc_o (arb_cyc),
        .s_stb_o (arb_stb),
        .s_we_o  (arb_we),
        .s_adr_o (arb_adr),
        .s_dat_o (arb_dat_w),
        .s_dat_i (arb_dat_r),
        .s_ack_i (arb_ack)
    );

    // ==========================================
    // 6. Memory-Mapped I/O Decoder (The Magic)
    // ==========================================
    logic is_io;
    assign is_io = (arb_adr == 32'h80000000); // Trigger only on this specific address

    // LED Hardware Register
    logic led_reg;
    logic led_ack;
    
    assign led_out = led_reg; // Wire the register to the physical pin

    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            led_reg <= 1'b0;
            led_ack <= 1'b0;
        end else begin
            led_ack <= 1'b0;
            // If the Arbiter is talking to our IO address...
            if (arb_cyc && arb_stb && is_io && !led_ack) begin
                if (arb_we) begin
                    led_reg <= arb_dat_w[0]; // Grab the lowest bit to turn LED on/off
                end
                led_ack <= 1'b1; // Tell the CPU we are done
            end
        end
    end

// ==========================================
    // 7. Main Memory (32KB BRAM)
    // ==========================================
    logic bram_ack;
    logic [31:0] bram_dat_r;

    // CHANGED THIS LINE:
    wb_bram_32k main_memory (
        .clk     (clk),
        .rst     (rst),
        .s_cyc_i (arb_cyc && !is_io), 
        .s_stb_i (arb_stb && !is_io),
        .s_we_i  (arb_we),
        .s_adr_i (arb_adr),
        .s_dat_i (arb_dat_w),
        .s_dat_o (bram_dat_r),
        .s_ack_o (bram_ack)
    );

    // ==========================================
    // 8. Multiplexing data back to the Arbiter
    // ==========================================
    // If we talked to IO, send the LED ack. Otherwise, send the BRAM ack.
    assign arb_ack   = is_io ? led_ack : bram_ack;
    assign arb_dat_r = is_io ? {31'h0, led_reg} : bram_dat_r;

endmodule
