`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/24/2026 10:48:18 AM
// Design Name: 
// Module Name: Program_counter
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

module Program_counter(
    input clk,
    input rst,
    input Stall,          // Replaced 'en' with 'Stall'
    input [31:0] next_PC,
    output reg [31:0] PC
    );
    
    // Changed to posedge rst to match your pipeline registers!
    always @(posedge clk or posedge rst) begin
        if(rst == 1) begin
            PC <= 32'b0;  // Fixed 31'b0 to 32'b0
        end
        else if(Stall == 0) begin // Only update if NOT stalling
            PC <= next_PC;
        end
    end
endmodule