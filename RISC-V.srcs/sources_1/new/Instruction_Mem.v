`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/24/2026 11:04:53 AM
// Design Name: 
// Module Name: Instruction_Mem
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


module Instruction_Mem(
    input [31:0] addr,
    output [31:0] data
);
    
    reg [31:0] memory [255:0];

    initial begin
        $readmemh("C:/Users/Devraj/OneDrive/Desktop/I-Chip_PS1/RISC-V/RISC-V.srcs/sim_1/new/verify.hex", memory);
    end

    // Safe read with out-of-bounds protection returning a NOP (0x00000013)
    assign data = (addr[31:2] < 256) ? memory[addr[31:2]] : 32'h00000013; 
endmodule