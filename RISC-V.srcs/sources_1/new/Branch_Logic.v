`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/25/2026 09:36:28 AM
// Design Name: 
// Module Name: Branch_Logic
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


module Branch_Logic(
    input [2:0] branch_type, // Dropping funct3 directly here
    input [31:0] rs1_val,
    input [31:0] rs2_val,
    output reg take_branch
);

always @(*) begin
 case (branch_type)
  3'b000 : take_branch = rs1_val == rs2_val ? 1 : 0; //BEQ
  3'b001 : take_branch = rs1_val != rs2_val ? 1 : 0; //BNE
  3'b100 : take_branch = $signed(rs1_val) < $signed(rs2_val) ? 1 : 0; //BLT
  3'b101 : take_branch = $signed(rs1_val) >= $signed(rs2_val) ? 1 : 0; //BGE
  3'b110 : take_branch = rs1_val < rs2_val ? 1 : 0; //BLTU
  3'b111 : take_branch = rs1_val >= rs2_val ? 1 : 0; //BGEU
  
  default: take_branch = 0;
 endcase
end
endmodule
