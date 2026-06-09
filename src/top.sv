module top (
    input  logic clk_27m,       
    input  logic btn_rst_n,
    
    output logic led_out,
    output logic uart_tx        
);

    // ==========================================
    // 1. System Clock and Reset
    // ==========================================
    logic clk;
    logic rst;

    assign clk = clk_27m;       
    assign rst = ~btn_rst_n;    

    // ==========================================
    // 2. Wishbone Master Arrays
    // ==========================================
    logic [3:0]       m_cyc;
    logic [3:0]       m_stb;
    logic [3:0]       m_we;
    logic [3:0][31:0] m_adr;
    logic [3:0][31:0] m_dat_w; 
    logic [3:0][31:0] m_dat_r; 
    logic [3:0]       m_ack;

    // ==========================================
    // 3. SimpleBus-to-Wishbone Bridges
    // ==========================================
    // Core 0 Signals
    logic c0_i_cmd_valid, c0_i_cmd_ready, c0_i_rsp_valid;
    logic [31:0] c0_i_cmd_adr, c0_i_rsp_dat;
    logic [2:0]  c0_i_cmd_size;
    
    logic c0_d_cmd_valid, c0_d_cmd_ready, c0_d_rsp_valid, c0_d_cmd_wr;
    logic [31:0] c0_d_cmd_adr, c0_d_cmd_dat_w, c0_d_rsp_dat;
    logic [2:0]  c0_d_cmd_size;

    // Core 1 Signals
    logic c1_i_cmd_valid, c1_i_cmd_ready, c1_i_rsp_valid;
    logic [31:0] c1_i_cmd_adr, c1_i_rsp_dat;
    logic [2:0]  c1_i_cmd_size;
    
    logic c1_d_cmd_valid, c1_d_cmd_ready, c1_d_rsp_valid, c1_d_cmd_wr;
    logic [31:0] c1_d_cmd_adr, c1_d_cmd_dat_w, c1_d_rsp_dat;
    logic [2:0]  c1_d_cmd_size;

    // Bridge Instantiations
    simplebus_to_wb bridge_c0_i (.clk(clk), .rst(rst), .cmd_valid(c0_i_cmd_valid), .cmd_ready(c0_i_cmd_ready), .cmd_adr(c0_i_cmd_adr), .cmd_size(c0_i_cmd_size), .cmd_wr(1'b0), .cmd_dat_w(32'h0), .rsp_valid(c0_i_rsp_valid), .rsp_dat_r(c0_i_rsp_dat), .wb_cyc(m_cyc[0]), .wb_stb(m_stb[0]), .wb_we(m_we[0]), .wb_adr(m_adr[0]), .wb_dat_w(m_dat_w[0]), .wb_ack(m_ack[0]), .wb_dat_r(m_dat_r[0]));
    simplebus_to_wb bridge_c0_d (.clk(clk), .rst(rst), .cmd_valid(c0_d_cmd_valid), .cmd_ready(c0_d_cmd_ready), .cmd_adr(c0_d_cmd_adr), .cmd_size(c0_d_cmd_size), .cmd_wr(c0_d_cmd_wr), .cmd_dat_w(c0_d_cmd_dat_w), .rsp_valid(c0_d_rsp_valid), .rsp_dat_r(c0_d_rsp_dat), .wb_cyc(m_cyc[1]), .wb_stb(m_stb[1]), .wb_we(m_we[1]), .wb_adr(m_adr[1]), .wb_dat_w(m_dat_w[1]), .wb_ack(m_ack[1]), .wb_dat_r(m_dat_r[1]));
    simplebus_to_wb bridge_c1_i (.clk(clk), .rst(rst), .cmd_valid(c1_i_cmd_valid), .cmd_ready(c1_i_cmd_ready), .cmd_adr(c1_i_cmd_adr), .cmd_size(c1_i_cmd_size), .cmd_wr(1'b0), .cmd_dat_w(32'h0), .rsp_valid(c1_i_rsp_valid), .rsp_dat_r(c1_i_rsp_dat), .wb_cyc(m_cyc[2]), .wb_stb(m_stb[2]), .wb_we(m_we[2]), .wb_adr(m_adr[2]), .wb_dat_w(m_dat_w[2]), .wb_ack(m_ack[2]), .wb_dat_r(m_dat_r[2]));
    simplebus_to_wb bridge_c1_d (.clk(clk), .rst(rst), .cmd_valid(c1_d_cmd_valid), .cmd_ready(c1_d_cmd_ready), .cmd_adr(c1_d_cmd_adr), .cmd_size(c1_d_cmd_size), .cmd_wr(c1_d_cmd_wr), .cmd_dat_w(c1_d_cmd_dat_w), .rsp_valid(c1_d_rsp_valid), .rsp_dat_r(c1_d_rsp_dat), .wb_cyc(m_cyc[3]), .wb_stb(m_stb[3]), .wb_we(m_we[3]), .wb_adr(m_adr[3]), .wb_dat_w(m_dat_w[3]), .wb_ack(m_ack[3]), .wb_dat_r(m_dat_r[3]));

    // ==========================================
    // 4. Core 0 Instantiation
    // ==========================================
    VexRiscv core0 (
        .clk                      (clk),
        .reset                    (rst),
        .timerInterrupt           (1'b0),
        .externalInterrupt        (1'b0),
        .softwareInterrupt        (1'b0),

        .iBus_cmd_valid           (c0_i_cmd_valid),
        .iBus_cmd_ready           (c0_i_cmd_ready),          
        .iBus_cmd_payload_address (c0_i_cmd_adr),
        .iBus_cmd_payload_size    (c0_i_cmd_size),          
        .iBus_rsp_valid           (c0_i_rsp_valid),    
        .iBus_rsp_payload_data    (c0_i_rsp_dat),     
        .iBus_rsp_payload_error   (1'b0),      

        .dBus_cmd_valid           (c0_d_cmd_valid),
        .dBus_cmd_ready           (c0_d_cmd_ready),          
        .dBus_cmd_payload_wr      (c0_d_cmd_wr),
        .dBus_cmd_payload_uncached(),          
        .dBus_cmd_payload_address (c0_d_cmd_adr),
        .dBus_cmd_payload_size    (c0_d_cmd_size),
        .dBus_cmd_payload_data    (c0_d_cmd_dat_w),
        .dBus_cmd_payload_mask    (),          
        .dBus_cmd_payload_last    (),
        .dBus_rsp_valid           (c0_d_rsp_valid),    
        .dBus_rsp_payload_last    (),
        .dBus_rsp_payload_data    (c0_d_rsp_dat),     
        .dBus_rsp_payload_error   (1'b0)
    );

    // ==========================================
    // 5. Core 1 Instantiation (TEMPORARILY ASLEEP)
    // ==========================================
    VexRiscv core1 (
        .clk                      (clk),
        .reset                    (1'b1), // SLEEPING FOR ISOLATION TEST
        .timerInterrupt           (1'b0),
        .externalInterrupt        (1'b0),
        .softwareInterrupt        (1'b0),

        .iBus_cmd_valid           (c1_i_cmd_valid),
        .iBus_cmd_ready           (c1_i_cmd_ready),          
        .iBus_cmd_payload_address (c1_i_cmd_adr),
        .iBus_cmd_payload_size    (c1_i_cmd_size),
        .iBus_rsp_valid           (c1_i_rsp_valid),    
        .iBus_rsp_payload_data    (c1_i_rsp_dat),     
        .iBus_rsp_payload_error   (1'b0),

        .dBus_cmd_valid           (c1_d_cmd_valid),
        .dBus_cmd_ready           (c1_d_cmd_ready),          
        .dBus_cmd_payload_wr      (c1_d_cmd_wr),
        .dBus_cmd_payload_uncached(),
        .dBus_cmd_payload_address (c1_d_cmd_adr),
        .dBus_cmd_payload_size    (c1_d_cmd_size),
        .dBus_cmd_payload_data    (c1_d_cmd_dat_w),
        .dBus_cmd_payload_mask    (),
        .dBus_cmd_payload_last    (),
        .dBus_rsp_valid           (c1_d_rsp_valid),    
        .dBus_rsp_payload_last    (),
        .dBus_rsp_payload_data    (c1_d_rsp_dat),     
        .dBus_rsp_payload_error   (1'b0)
    );

    // ==========================================
    // 6. Arbiter Instantiation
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
    // 7. Memory-Mapped I/O Decoders
    // ==========================================
    logic is_led, is_uart;
    
    assign is_led  = (arb_adr == 32'h80000000); 
    assign is_uart = (arb_adr == 32'h80000004);

    // ==========================================
    // 8. LED Hardware Register
    // ==========================================
    logic led_reg;
    logic led_ack;
    assign led_out = led_reg;

    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            led_reg <= 1'b0;
            led_ack <= 1'b0;
        end else begin
            led_ack <= 1'b0;
            if (arb_cyc && arb_stb && is_led && !led_ack) begin
                if (arb_we) begin
                    led_reg <= arb_dat_w[0];
                end
                led_ack <= 1'b1;
            end
        end
    end

    // ==========================================
    // 9. UART Module Instantiation
    // ==========================================
    logic uart_ack;

    wb_uart uart_module (
        .clk     (clk),
        .rst     (rst),
        .s_cyc_i (arb_cyc && is_uart),
        .s_stb_i (arb_stb && is_uart),
        .s_we_i  (arb_we),
        .s_adr_i (arb_adr),
        .s_dat_i (arb_dat_w),
        .s_dat_o (),
        .s_ack_o (uart_ack),
        .tx_pin  (uart_tx)
    );

    // ==========================================
    // 10. Main Memory (32KB BRAM)
    // ==========================================
    logic bram_ack;
    logic [31:0] bram_dat_r;

    wb_bram_32k main_memory (
        .clk     (clk),
        .rst     (rst),
        .s_cyc_i (arb_cyc && !is_led && !is_uart), 
        .s_stb_i (arb_stb && !is_led && !is_uart),
        .s_we_i  (arb_we),
        .s_adr_i (arb_adr),
        .s_dat_i (arb_dat_w),
        .s_dat_o (bram_dat_r),
        .s_ack_o (bram_ack)
    );

    // ==========================================
    // 11. Bus Multiplexer
    // ==========================================
    assign arb_ack   = is_led ? led_ack : (is_uart ? uart_ack : bram_ack);
    assign arb_dat_r = is_led ? {31'h0, led_reg} : (is_uart ? 32'h0 : bram_dat_r);

endmodule

// ==========================================
// THE FULLY LATCHED BURST BRIDGE
// ==========================================
module simplebus_to_wb (
    input  logic clk,
    input  logic rst,

    input  logic        cmd_valid,
    output logic        cmd_ready,
    input  logic [31:0] cmd_adr,
    input  logic [2:0]  cmd_size,   
    input  logic        cmd_wr,
    input  logic [31:0] cmd_dat_w,
    output logic        rsp_valid,
    output logic [31:0] rsp_dat_r,

    output logic        wb_cyc,
    output logic        wb_stb,
    output logic        wb_we,
    output logic [31:0] wb_adr,
    output logic [31:0] wb_dat_w,
    input  logic        wb_ack,
    input  logic [31:0] wb_dat_r
);

    typedef enum logic [1:0] {IDLE, BURST, COOLOFF} state_t;
    state_t state;

    logic [31:0] current_adr;
    logic [31:0] latched_dat_w;  // NEW: Holds the CPU's data
    logic        latched_we;     // NEW: Holds the CPU's write flag
    logic [3:0]  burst_count;
    logic [3:0]  burst_len;

    // Decode VexRiscv payload size
    always_comb begin
        case (cmd_size)
            3'b010: burst_len = 1; 
            3'b011: burst_len = 2; 
            3'b100: burst_len = 4; 
            3'b101: burst_len = 8; 
            default: burst_len = 1; 
        endcase
    end

    // Drive the Wishbone bus using our latched safe-states
    assign wb_adr   = current_adr;
    assign wb_dat_w = latched_dat_w;
    assign wb_we    = latched_we;

    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            state         <= IDLE;
            wb_cyc        <= 0;
            wb_stb        <= 0;
            cmd_ready     <= 0;
            rsp_valid     <= 0;
            current_adr   <= 0;
            latched_dat_w <= 0;
            latched_we    <= 0;
            burst_count   <= 0;
        end else begin
            cmd_ready <= 0;
            rsp_valid <= 0;

            case (state)
                IDLE: begin
                    if (cmd_valid && !wb_ack) begin
                        current_adr   <= cmd_adr;
                        latched_dat_w <= cmd_dat_w; // Lock in the data
                        latched_we    <= cmd_wr;    // Lock in the write flag
                        burst_count   <= 0;
                        
                        wb_cyc        <= 1;
                        wb_stb        <= 1;
                        cmd_ready     <= 1; 
                        state         <= BURST;
                    end
                end

                BURST: begin
                    if (wb_ack) begin
                        rsp_valid <= 1;
                        rsp_dat_r <= wb_dat_r;

                        if (burst_count == burst_len - 1) begin
                            wb_cyc <= 0;
                            wb_stb <= 0;
                            state  <= COOLOFF;
                        end else begin
                            burst_count <= burst_count + 1;
                            current_adr <= current_adr + 4;
                        end
                    end
                end

                COOLOFF: begin
                    if (!wb_ack) begin
                        state <= IDLE;
                    end
                end
                
                default: state <= IDLE;
            endcase
        end
    end
endmodule