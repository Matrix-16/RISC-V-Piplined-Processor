`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/25/2026 08:53:47 AM
// Design Name: 
// Module Name: Imm_Gen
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


module Imm_Gen(
    input [31:0] Instruction,
    output reg [31:0] Immediate
    );
    
//    reg [6:0] opcode = Instruction[6:0];
    always @(*) begin
     case (Instruction[6:0])
      7'b0010011: Immediate = {{20{Instruction[31]}},Instruction[31:20]}; //I-Type
      7'b0100011: Immediate = {{20{Instruction[31]}},Instruction[31:25],Instruction[11:7]}; //S-type
      7'b1100011: Immediate = {{20{Instruction[31]}},Instruction[7],Instruction[30:25],Instruction[11:8],1'b0}; //B-Type
      7'b0110111: Immediate = {Instruction[31:12],{12{1'b0}}}; //U-type
      7'b1101111: Immediate = {{12{Instruction[31]}},Instruction[19:12],Instruction[20],Instruction[30:21],1'b0}; //J-Type
     endcase
    end
endmodule
