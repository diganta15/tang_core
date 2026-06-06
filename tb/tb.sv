`timescale 1ns/1ps

module tb_top;

    // 1. Declare signals
    logic clk_27m;
    logic btn_rst_n;

    // 2. Instantiate the Device Under Test (DUT)
    top dut (
        .clk_27m(clk_27m),
        .btn_rst_n(btn_rst_n)
    );

    // 3. Generate the 27MHz Clock (Period ~ 37.03ns)
    initial clk_27m = 0;
    always #18.51 clk_27m = ~clk_27m;

    // 4. Test Sequence
    initial begin
        // Setup waveform dumping for GTKWave
        $dumpfile("soc_wave.vcd");
        $dumpvars(0, tb_top);

        $display("Starting Simulation...");

        // Press the reset button (Active Low)
        btn_rst_n = 1'b0;
        #100;
        
        // Release reset
        btn_rst_n = 1'b1;
        $display("Reset released. CPUs are running...");

        // Let it run for 50,000 nanoseconds
        #50000;

        $display("Simulation Finished.");
        $finish;
    end

    // 5. Hardware Monitor (Optional but helpful)
    // Watch the Wishbone bus for a specific write to see if the software succeeded
    always_ff @(posedge clk_27m) begin
        if (dut.arbiter.s_cyc_o && dut.arbiter.s_stb_o && dut.arbiter.s_we_o && dut.arbiter.s_ack_i) begin
            $display("Time: %0t | Memory WRITE to %h : Data = %h", $time, dut.arbiter.s_adr_o, dut.arbiter.s_dat_o);
        end
    end

endmodule