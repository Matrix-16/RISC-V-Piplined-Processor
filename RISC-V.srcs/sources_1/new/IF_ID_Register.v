`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/27/2026 11:24:50 AM
// Design Name: 
// Module Name: IF_ID_Register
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


module IF_ID_Register(
    input clk,
    input rst,
    input [31:0] PC,
    input [31:0] Instruction,
    input Stall,
    input Flush,
    output reg [31:0] PC_ID,
    output reg [31:0] Instr_ID
    );
    
    always @(posedge clk or posedge rst) begin
     if(rst == 1) begin 
      PC_ID <= 32'b0;
      Instr_ID <= 32'b0;
      end
     else if (Flush == 1) begin
      PC_ID <= 32'b0;
      Instr_ID <= 32'b0;
      end
     else if(Stall == 0) begin
     PC_ID <= PC;
     Instr_ID <= Instruction;
    end
   end
endmodule
