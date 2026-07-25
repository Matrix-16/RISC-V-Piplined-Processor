`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/27/2026 08:48:51 AM
// Design Name: 
// Module Name: Forwarding_unit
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


module Forwarding_unit(
    input [4:0] rs1_EX,
    input [4:0] rs2_EX,
    input [4:0] rd_MEM,
    input regwrite_MEM,
    input [4:0] rd_WB,
    input regwrite_WB,
    output reg [1:0] ForwardA,
    output reg [1:0] ForwardB
    );
    
    always @(*) begin
     if(regwrite_MEM == 1 && (rd_MEM != 5'b0) && (rd_MEM == rs1_EX)) ForwardA = 2'b10;
     else if(regwrite_WB == 1 && (rd_WB != 5'b0) && (rd_WB == rs1_EX)) ForwardA = 2'b01;
     else ForwardA = 2'b00;
     
     if(regwrite_MEM == 1 && (rd_MEM != 5'b0) && (rd_MEM == rs2_EX)) ForwardB = 2'b10;
     else if(regwrite_WB == 1 && (rd_WB != 5'b0) && (rd_WB == rs2_EX)) ForwardB = 2'b01;
     else ForwardB = 2'b00;
    end
endmodule
