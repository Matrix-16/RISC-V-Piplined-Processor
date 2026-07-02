`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/25/2026 09:56:44 AM
// Design Name: 
// Module Name: Hazard_Unit
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Hazard_Unit(
// ==========================================
    // Control Hazard Ports (Branching)
    // ==========================================
    input  take_branch,       // Trigger from EX stage
    output reg flush_IF_ID,   // Clears the IF/ID register
    
    // ==========================================
    // Data Hazard Ports (Load-Use Stalls)
    // ==========================================
    input [4:0] rs1_ID,       // Source 1 from ID stage
    input [4:0] rs2_ID,       // Source 2 from ID stage
    input [4:0] rd_EX,        // Destination from EX stage
    input       MemRead_EX,   // Is the EX instruction a LOAD?
    
    output reg stall_PC,      // Freezes the Program Counter
    output reg stall_IF_ID,   // Freezes the IF/ID register
    
    // ==========================================
    // Shared Output
    // ==========================================
    output reg flush_ID_EX    // Clears the ID/EX register (used by both!)
    );
    
    always @(*) begin
    // 1. Default State: Let the pipeline flow normally
    stall_PC    = 1'b0;
    stall_IF_ID = 1'b0;
    flush_IF_ID = 1'b0;
    flush_ID_EX = 1'b0;

    // 2. Data Hazard: Load-Use Stall Detection
    if ( MemRead_EX && (rd_EX != 5'b0) && ((rd_EX == rs1_ID) || (rd_EX == rs2_ID)) ) begin
        // Freeze the front of the pipeline
        stall_PC    = 1'b1;
        stall_IF_ID = 1'b1;
        // Inject a NOP bubble into the Execute stage
        flush_ID_EX = 1'b1; 
    end
    
    // 3. Control Hazard: Branch Taken Detection
    else if (take_branch) begin
        // Flush the instructions that were fetched incorrectly
        flush_IF_ID = 1'b1;
        flush_ID_EX = 1'b1;
    end
end
endmodule
