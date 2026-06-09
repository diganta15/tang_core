module wb_arbiter_4to1 (
    input  logic clk,
    input  logic rst,

    // 4 Wishbone Masters
    input  logic [3:0]       m_cyc_i,
    input  logic [3:0]       m_stb_i,
    input  logic [3:0]       m_we_i,
    input  logic [3:0][31:0] m_adr_i,
    input  logic [3:0][31:0] m_dat_i,
    output logic [3:0][31:0] m_dat_o,
    output logic [3:0]       m_ack_o,

    // 1 Wishbone Slave (Multiplexed output)
    output logic        s_cyc_o,
    output logic        s_stb_o,
    output logic        s_we_o,
    output logic [31:0] s_adr_o,
    output logic [31:0] s_dat_o,
    input  logic [31:0] s_dat_i,
    input  logic        s_ack_i
);

    typedef enum logic {IDLE, ACTIVE} state_t;
    state_t state;
    
    logic [1:0] grant;
    logic [1:0] next_grant;

    // Simple Round-Robin priority logic
    always_comb begin
        next_grant = grant;
        if (m_cyc_i[grant]) begin
            next_grant = grant;
        end else if (m_cyc_i[(grant + 1) % 4]) begin
            next_grant = (grant + 1) % 4;
        end else if (m_cyc_i[(grant + 2) % 4]) begin
            next_grant = (grant + 2) % 4;
        end else if (m_cyc_i[(grant + 3) % 4]) begin
            next_grant = (grant + 3) % 4;
        end
    end

    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            grant <= 0;
        end else begin
            case (state)
                IDLE: begin
                    if (m_cyc_i != 4'b0000) begin
                        grant <= next_grant;
                        state <= ACTIVE;
                    end
                end
                ACTIVE: begin
                    if (!m_cyc_i[grant]) begin
                        state <= IDLE; // Master dropped cycle, return to IDLE to switch safely
                    end
                end
            endcase
        end
    end

    // THE FIX: Strict state-gating on master signals prevents combinatorial glitches
    assign s_cyc_o = (state == ACTIVE) ? m_cyc_i[grant] : 1'b0;
    assign s_stb_o = (state == ACTIVE) ? m_stb_i[grant] : 1'b0;
    
    assign s_we_o  = m_we_i[grant];
    assign s_adr_o = m_adr_i[grant];
    assign s_dat_o = m_dat_i[grant];

    // Route slave responses back to the active master only
    always_comb begin
        m_dat_o = '0;
        m_ack_o = '0;
        if (state == ACTIVE) begin
            m_dat_o[grant] = s_dat_i;
            m_ack_o[grant] = s_ack_i;
        end
    end

endmodule