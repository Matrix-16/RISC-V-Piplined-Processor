`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/27/2026 12:12:49 PM
// Design Name: 
// Module Name: MEM_WB_Register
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


module MEM_WB_Register(
    input clk,
    input rst,
    input RegWrite_MEM,
    input Result_src_MEM,
    input [31:0] ALU_result_MEM,
    input [31:0] ReadData,
    input [4:0] rd_addr_MEM,
    output reg RegWrite_WB,
    output reg  Result_src_WB,
    output reg [31:0] ALU_result_WB,
    output reg [31:0] ReadData_WB,
    output reg [4:0] rd_addr_WB
    );
    
    always @(posedge clk or posedge rst) begin
     if(rst == 1) begin
     RegWrite_WB <= 0;
     Result_src_WB <= 0;
     ALU_result_WB <= 32'b0;
     ReadData_WB <= 32'b0;
     rd_addr_WB <= 5'b0;
      end
     else begin
     RegWrite_WB <= RegWrite_MEM;
     Result_src_WB <= Result_src_MEM;
     ALU_result_WB <= ALU_result_MEM;
     ReadData_WB <= ReadData;
     rd_addr_WB <= rd_addr_MEM;
      end
    end
endmodule
