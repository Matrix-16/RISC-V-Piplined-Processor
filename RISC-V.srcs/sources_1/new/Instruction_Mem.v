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
    reg [31:0] memory [31:0];

    // Shift right by 2 (divide by 4) to convert byte-address to word-index
    assign data = memory[addr[31:2]]; 
endmodule
