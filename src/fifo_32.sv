module fifo_32 (
    input  logic       clk,
    input  logic       rst,
    
    // Write Interface (From Bus/Processor)
    input  logic       wr_en,
    input  logic [7:0] wr_data,
    output logic       full,
    
    // Read Interface (To UART TX)
    input  logic       rd_en,
    output logic [7:0] rd_data,
    output logic       empty
);

    // 32-byte memory array (Stored in distributed SSRAM)
    logic [7:0] mem [0:31];
    
    // Pointers and counter
    logic [4:0] wr_ptr, rd_ptr;
    logic [5:0] count; // 0 to 32 to track capacity

    assign full  = (count == 6'd32);
    assign empty = (count == 6'd0);

    // Write Logic
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            wr_ptr <= 5'd0;
        end else if (wr_en && !full) begin
            mem[wr_ptr] <= wr_data;
            wr_ptr      <= wr_ptr + 5'd1;
        end
    end

    // Read Logic
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            rd_ptr  <= 5'd0;
            rd_data <= 8'd0;
        end else if (rd_en && !empty) begin
            rd_data <= mem[rd_ptr];
            rd_ptr  <= rd_ptr + 5'd1;
        end
    end

    // Counter Logic (Tracks how many bytes are in the FIFO)
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            count <= 6'd0;
        end else begin
            case ({wr_en && !full, rd_en && !empty})
                2'b10:  count <= count + 6'd1; // Wrote a byte
                2'b01:  count <= count - 6'd1; // Read a byte
                default: count <= count;       // No change or simultaneous R/W
            endcase
        end
    end

endmodule