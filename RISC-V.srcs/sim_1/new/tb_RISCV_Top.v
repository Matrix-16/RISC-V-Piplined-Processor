`timescale 1ns / 1ps

module tb_rv32i_top;

    // =========================================================================
    // Signal Declarations
    // =========================================================================
    reg clk;
    reg reset;

    // Simulation status tracking
    integer cycle_count;
    parameter MAX_CYCLES = 1000; // Watchdog limit to prevent infinite hangs

    // =========================================================================
    // Device Under Test (DUT) Instantiation
    // =========================================================================
    // Replace 'rv32i_top' with your actual top-level module name
    RISCV uut (
        .clk   (clk),
        .rst (reset)
    );

    // =========================================================================
    // Clock Generation (100 MHz -> 10ns Period)
    // =========================================================================
    always #5 clk = ~clk;

    // =========================================================================
    // Test Control & Initialization
    // =========================================================================
    initial begin
        // Initialize signals
        clk = 0;
        reset = 1;
        cycle_count = 0;

        $display("\n==================================================");
        $display("   STARTING RISC-V RV32I PIPELINE VERIFICATION    ");
        $display("==================================================\n");

        // ---------------------------------------------------------------------
        // Load compiled program into Instruction Memory
        // Adjust the path to 'hazard_test.hex' and internal memory path as needed
        // ---------------------------------------------------------------------
        
        $display("[INFO] Memory initialized with hazard_test.hex\n");

        // Hold reset active for 20ns (2 clock cycles), then release
        #20;
        reset = 0;
        $display("[INFO] Reset released. Processor executing...\n");
    end

    // =========================================================================
    // Cycle Counter & Watchdog Timeout
    // =========================================================================
    always @(posedge clk) begin
        if (!reset) begin
            cycle_count <= cycle_count + 1;

            if (cycle_count >= MAX_CYCLES) begin
                $display("\n==================================================");
                $display(" [TIMEOUT ERROR] Maximum cycle limit (%0d cycles) reached!", MAX_CYCLES);
                $display(" Simulation killed. Check for hazard/stall deadlock loops.");
                $display("==================================================\n");
                $finish;
            end
        end
    end

    // =========================================================================
    // Result Monitor: Inspecting Register x3 (gp)
    // =========================================================================
    // Replace 'uut.u_regfile.registers[3]' with the actual hierarchical path
    // to Register 3 (x3) inside your Register File instance.
    // =========================================================================
    always @(posedge clk) begin
        if (!reset) begin
            case (uut.reg_file.register[3])
                
                // PASS Status Code
                32'd1: begin
                    $display("\n==================================================");
                    $display(" [SUCCESS] ALL PIPELINE & HAZARD TESTS PASSED!    ");
                    $display(" Total Execution Cycles: %0d", cycle_count);
                    $display("==================================================\n");
                    $finish;
                end

                // FAIL Status Codes
                32'd10: begin
                    $display("\n[FAIL] Test 1: Basic ALU execution failed! (Cycle %0d)", cycle_count);
                    $finish;
                end

                32'd20: begin
                    $display("\n[FAIL] Test 2/3: Forwarding logic failed! (EX-to-EX or MEM-to-EX) (Cycle %0d)", cycle_count);
                    $finish;
                end

                32'd30: begin
                    $display("\n[FAIL] Test 4: Load-Use Hazard Stall/Forwarding failed! (Cycle %0d)", cycle_count);
                    $finish;
                end

                32'd99: begin
                    $display("\n[FAIL] Test 5: Control Hazard Branch Flush failed! (Flushed instruction executed) (Cycle %0d)", cycle_count);
                    $finish;
                end

            endcase
        end
    end

endmodule