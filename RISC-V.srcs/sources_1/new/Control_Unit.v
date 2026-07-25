`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/27/2026 09:27:15 AM
// Design Name: 
// Module Name: Control_Unit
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


module Control_Unit(
    input [6:0] opcode,
    input [2:0] func3,
    input [6:0] func7,
    output reg [3:0] ALU_op,
    output reg MEM_read,
    output reg MEM_write,
    output reg RegWrite,
    output reg ALUsrc,
    output reg Result_src,
    output reg Branch
    );
    
    always @(*) begin
     ALU_op = 4'b0;
     MEM_read = 0;
     MEM_write = 0;
     RegWrite = 0;
     ALUsrc = 0;
     Result_src = 0;
     Branch = 0;
     case(opcode) 
      7'b0000011 : begin
       ALUsrc = 1;
       MEM_read = 1;
       Result_src = 1;
       RegWrite = 1;
       ALU_op = 4'b0000;
       end
      7'b0100011 : begin
       ALUsrc = 1;
       MEM_write = 1;
       ALU_op = 4'b0000;
       end
       
      7'b1100011 : Branch = 1;
      
      7'b0110011 : begin // R-Type
       RegWrite = 1;
       ALUsrc = 0;
       
       case(func3) 
        3'b000 : begin
         if(func7[5] == 1) ALU_op = 4'b0001 ;
         else ALU_op = 4'b0000;
         end
        3'b001 : begin
          ALU_op = 4'b0101;
         end
        3'b010 : begin
         ALU_op = 4'b1000;
         end
        3'b011 : begin
         ALU_op = 4'b1001;
         end
        3'b100 : begin 
         ALU_op = 4'b0100;
         end
        3'b101 : begin
         if(func7[5] == 0 ) ALU_op = 4'b0110;
         else ALU_op = 4'b0111;
         end
        3'b110 : begin
         ALU_op = 4'b0011;
         end
        3'b111 : begin 
         ALU_op = 4'b0010;
         end
        endcase
       end
       
      7'b0010011 : begin //I-Type
       RegWrite = 1;
       ALUsrc = 1;
       case(func3) 
        3'b000 : begin
          ALU_op = 4'b0000;
         end
        3'b001 : begin
          ALU_op = 4'b0101;
         end
        3'b010 : begin
         ALU_op = 4'b1000;
         end
        3'b011 : begin
         ALU_op = 4'b1001;
         end
        3'b100 : begin 
         ALU_op = 4'b0100;
         end
        3'b101 : begin
         if(func7[5] == 0 ) ALU_op = 4'b0110;
         else ALU_op = 4'b0111;
         end
        3'b110 : begin
         ALU_op = 4'b0011;
         end
        3'b111 : begin 
         ALU_op = 4'b0010;
         end
        endcase
       end
       
      7'b0110111 : begin // LUI
       RegWrite = 1;
       ALUsrc = 1; 
       // Note: Your ALU needs to either add 0 + Imm, or just pass the Imm through. 
       // If your register file reads x0 for rs1 here, ALU_op = 4'b0000 (ADD) will work.
       ALU_op = 4'b0000; 
      end
      
      7'b0010111 : begin // AUIPC
       RegWrite = 1;
       ALUsrc = 1; // Assuming your ALU handles PC + Imm if routed correctly
       ALU_op = 4'b0000;
      end
      
      7'b1101111 : begin // JAL
       RegWrite = 1; // Needs to write PC+4 to rd
       Branch = 1;   // Or a dedicated Jump signal depending on your architecture
      end
      
      7'b1100111 : begin // JALR
       RegWrite = 1; // Needs to write PC+4 to rd
       Branch = 1;   // Or a dedicated Jump signal 
      end
      endcase
    
    end
endmodule
