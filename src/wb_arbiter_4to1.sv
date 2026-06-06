module wb_arbiter_4to1 (
    input  logic clk,
    input  logic rst,

    // ==========================================
    // 4 Masters Interface (Array Format)
    // [0]=C0_I, [1]=C0_D, [2]=C1_I, [3]=C1_D
    // ==========================================
    input  logic [3:0]       m_cyc_i,
    input  logic [3:0]       m_stb_i,
    input  logic [3:0]       m_we_i,
    input  logic [3:0][31:0] m_adr_i,
    input  logic [3:0][31:0] m_dat_i,
    output logic [3:0][31:0] m_dat_o,
    output logic [3:0]       m_ack_o,

    // ==========================================
    // 1 Slave Interface (To Main Memory)
    // ==========================================
    output logic        s_cyc_o,
    output logic        s_stb_o,
    output logic        s_we_o,
    output logic [31:0] s_adr_o,
    output logic [31:0] s_dat_o,
    input  logic [31:0] s_dat_i,
    input  logic        s_ack_i
);

    // Arbitration State
    logic [1:0] grant; // Which master currently owns the bus (0, 1, 2, or 3)
    logic       busy;  // 1 if a transaction is currently locked in progress

    // ==========================================
    // 1. ROUND-ROBIN STATE MACHINE
    // ==========================================
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            grant <= 2'b00;
            busy  <= 1'b0;
        end else begin
            if (!busy) begin
                // Bus is free. Check if anyone is requesting (cyc is high).
                // We check in a rotating order based on the LAST granted master
                // to ensure absolute fairness (no starvation).
                if      (m_cyc_i[(grant + 1) % 4]) grant <= (grant + 1) % 4;
                else if (m_cyc_i[(grant + 2) % 4]) grant <= (grant + 2) % 4;
                else if (m_cyc_i[(grant + 3) % 4]) grant <= (grant + 3) % 4;
                else if (m_cyc_i[grant])           grant <= grant; 
                
                // If ANY master is requesting, lock the bus
                if (m_cyc_i != 4'b0000) begin
                    busy <= 1'b1;
                end
            end else begin
                // Bus is busy. Wait for the granted master to drop its 'cyc' signal.
                if (m_cyc_i[grant] == 1'b0) begin
                    busy <= 1'b0;
                end
            end
        end
    end

    // ==========================================
    // 2. SIGNAL MULTIPLEXING (Masters -> Slave)
    // ==========================================
    assign s_cyc_o = m_cyc_i[grant];
    assign s_stb_o = m_stb_i[grant];
    assign s_we_o  = m_we_i[grant];
    assign s_adr_o = m_adr_i[grant];
    assign s_dat_o = m_dat_i[grant];

    // ==========================================
    // 3. SIGNAL DEMULTIPLEXING (Slave -> Masters)
    // ==========================================
    always_comb begin
        for (int i = 0; i < 4; i++) begin
            // Broadcast read data to all masters
            m_dat_o[i] = s_dat_i; 
            
            // Only the legally granted master receives the Slave's ACK signal
            if (i == grant) begin
                m_ack_o[i] = s_ack_i;
            end else begin
                m_ack_o[i] = 1'b0; 
            end
        end
    end

endmodule
