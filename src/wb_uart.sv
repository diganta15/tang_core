module wb_uart (
    input  logic        clk,
    input  logic        rst,

    // Wishbone Slave Interface
    input  logic        s_cyc_i,
    input  logic        s_stb_i,
    input  logic        s_we_i,
    input  logic [31:0] s_adr_i,
    input  logic [31:0] s_dat_i,
    output logic [31:0] s_dat_o,
    output logic        s_ack_o,

    // Physical UART Pin
    output logic        tx_pin
);

    // Address match for UART (0x80000004)
    localparam logic [31:0] UART_ADDR = 32'h80000004;
    logic is_uart;
    assign is_uart = (s_adr_i == UART_ADDR);

    // FIFO Signals
    logic       fifo_wr;
    logic [7:0] fifo_din;
    logic       fifo_full;
    logic       fifo_rd;
    logic [7:0] fifo_dout;
    logic       fifo_empty;

    // Instantiate your SSRAM FIFO
    fifo_32 tx_fifo (
        .clk     (clk),
        .rst     (rst),
        .wr_en   (fifo_wr),
        .wr_data (fifo_din),
        .full    (fifo_full),
        .rd_en   (fifo_rd),
        .rd_data (fifo_dout),
        .empty   (fifo_empty)
    );

    // Wishbone Write to FIFO
    assign fifo_wr  = s_cyc_i && s_stb_i && is_uart && s_we_i && !fifo_full;
    assign fifo_din = s_dat_i[7:0];

    // Wishbone Acknowledge
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            s_ack_o <= 1'b0;
        end else begin
            s_ack_o <= (s_cyc_i && s_stb_i && is_uart && !s_ack_o);
        end
    end
    assign s_dat_o = 32'h0;

    // ==========================================
    // UART Baud Rate Generator (50MHz / 115200)
    // ==========================================
    // 50,000,000 / 115200 = 434.027
    logic [15_0:0] baud_counter;
    logic          baud_tick;

    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            baud_counter <= 16'd0;
            baud_tick    <= 1'b0;
        end else if (baud_counter == 16'd434) begin
            baud_counter <= 16'd0;
            baud_tick    <= 1'b1;
        end else begin
            baud_counter <= baud_counter + 16'd1;
            baud_tick    <= 1'b0;
        end
    end

    // ==========================================
    // UART Serializer State Machine
    // ==========================================
    typedef enum logic [1:0] { 
        IDLE = 2'b00, 
        START = 2'b01, 
        DATA = 2'b10, 
        STOP = 2'b11 
    } state_t;

    state_t state;
    logic [3:0] bit_index;
    logic [7:0] shift_reg;

    assign fifo_rd = (state == IDLE) && !fifo_empty && baud_tick;

    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            state     <= IDLE;
            tx_pin    <= 1'b1; // Idle state for UART is high
            shift_reg <= 8'h00;
            bit_index <= 4'd0;
        end else begin
            case (state)
                IDLE: begin
                    tx_pin <= 1'b1;
                    if (fifo_rd) begin
                        shift_reg <= fifo_dout;
                        state     <= START;
                    end
                end

                START: begin
                    if (baud_tick) begin
                        tx_pin    <= 1'b0; // Start bit
                        bit_index <= 4'd0;
                        state     <= DATA;
                    end
                end

                DATA: begin
                    if (baud_tick) begin
                        tx_pin <= shift_reg[0];
                        shift_reg <= shift_reg >> 1;
                        
                        if (bit_index == 4'd7) begin
                            state <= STOP;
                        end else begin
                            bit_index <= bit_index + 4'd1;
                        end
                    end
                end

                STOP: begin
                    if (baud_tick) begin
                        tx_pin <= 1'b1; // Stop bit
                        state  <= IDLE;
                    end
                end
            endcase
        end
    end

endmodule