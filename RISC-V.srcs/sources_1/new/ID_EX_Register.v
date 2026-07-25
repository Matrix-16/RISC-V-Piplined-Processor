`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/27/2026 11:41:25 AM
// Design Name: 
// Module Name: ID_EX_Register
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


module ID_EX_Register(
    input RegWrite,
    input Result_src,
    input MEM_read,
    input MEM_write,
    input [3:0] ALU_op,
    input ALUsrc,
    input Branch,
    input [31:0] rs1_data,
    input [31:0] rs2_data,
    input [31:0] Imm_out,
    input [4:0] rs1_addr,
    input [4:0] rs2_addr,
    input [4:0] rd_addr,
    input [31:0] PC_ID,
    input Flush,
    input clk,
    input rst,
    input [2:0] func3,
    output reg [2:0] func3_EX,
    output reg RegWrite_EX,
    output reg Result_src_EX,
    output reg MEM_read_EX,
    output reg MEM_write_EX,
    output reg Branch_EX,
    output reg [3:0] ALU_op_EX,
    output reg ALUsrc_EX,
    output reg [31:0] PC_EX,
    output reg [31:0] rs1_data_EX,
    output reg [31:0] rs2_data_EX,
    output reg [31:0] Imm_EX,
    output reg [4:0] rs1_addr_EX,
    output reg [4:0] rs2_addr_EX,
    output reg [4:0] rd_addr_EX
    );
    
    always @(posedge clk or posedge rst) begin
     if(rst == 1) begin
      RegWrite_EX <= 0;
      Result_src_EX <= 0;
      MEM_read_EX <= 0;
      MEM_write_EX <= 0;
      Branch_EX <= 0;
      ALU_op_EX <= 4'b0;
      ALUsrc_EX <= 0;
      PC_EX <= 32'b0;
      rs1_data_EX <= 32'b0;
      rs2_data_EX <= 32'b0;
      Imm_EX <= 32'b0;
      func3_EX <= 3'b0;
      rs1_addr_EX <= 5'b0;
      rs2_addr_EX <= 5'b0;
      rd_addr_EX <= 5'b0;
      end
     else if (Flush == 1) begin
      RegWrite_EX <= 0;
      Result_src_EX <= 0;
      MEM_read_EX <= 0;
      MEM_write_EX <= 0;
      Branch_EX <= 0;
      ALU_op_EX <= 4'b0;
      ALUsrc_EX <= 0;
      PC_EX <= 32'b0;
      rs1_data_EX <= 32'b0;
      rs2_data_EX <= 32'b0;
      func3_EX <= 3'b0;
      Imm_EX <= 32'b0;
      rs1_addr_EX <= 5'b0;
      rs2_addr_EX <= 5'b0;
      rd_addr_EX <= 5'b0;
      end
     else begin
      RegWrite_EX <= RegWrite;
      Result_src_EX <= Result_src;
      MEM_read_EX <= MEM_read;
      MEM_write_EX <= MEM_write;
      Branch_EX <= Branch;
      ALU_op_EX <= ALU_op;
      ALUsrc_EX <= ALUsrc;
      PC_EX <= PC_ID;
      rs1_data_EX <= rs1_data;
      rs2_data_EX <= rs2_data;
      Imm_EX <= Imm_out;
      rs1_addr_EX <= rs1_addr;
      rs2_addr_EX <= rs2_addr;
      rd_addr_EX <= rd_addr;
      func3_EX <= func3;
      end
    end
endmodule
