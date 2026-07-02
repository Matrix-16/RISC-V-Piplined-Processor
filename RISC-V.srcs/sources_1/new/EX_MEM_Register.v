`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/27/2026 11:58:22 AM
// Design Name: 
// Module Name: EX_MEM_Register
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


module EX_MEM_Register(
    input clk,
    input rst,
    input RegWrite_EX,
    input Result_src_EX,
    input MEM_read_EX,
    input MEM_write_EX,
    input [31:0] ALU_result,
    input [31:0] WriteData,
    input [4:0] rd_addr_EX,
    output reg RegWrite_MEM,
    output reg Result_src_MEM,
    output reg MEM_read_MEM,
    output reg MEM_write_MEM,
    output reg [31:0] ALU_result_MEM,
    output reg [31:0] WriteData_MEM,
    output reg [4:0] rd_addr_MEM
    );
    
    always @(posedge clk or posedge rst) begin
     if(rst == 1) begin
      RegWrite_MEM <= 0;
      Result_src_MEM <= 0;
      MEM_read_MEM <= 0;
      MEM_write_MEM <= 0;
      ALU_result_MEM <= 32'b0;
      WriteData_MEM <= 32'b0;
      rd_addr_MEM <= 5'b0;
      end
     else begin
      RegWrite_MEM <= RegWrite_EX;
      Result_src_MEM <= Result_src_EX;
      MEM_read_MEM <= MEM_read_EX;
      MEM_write_MEM <= MEM_write_EX;
      ALU_result_MEM <= ALU_result;
      WriteData_MEM <= WriteData;
      rd_addr_MEM <= rd_addr_EX;
      end
    end
endmodule
