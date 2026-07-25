`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/27/2026 09:14:07 AM
// Design Name: 
// Module Name: Memory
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


module Memory(
    input clk,
    input mem_write,
    input mem_read,
    input [31:0] addr,
    input [31:0] data_in,
    output [31:0] data_out
    );
    reg [31:0] memory [0:1023];

// Add this block!
integer i;
initial begin
    for (i = 0; i < 1024; i = i + 1) begin
        memory[i] = 32'b0;
    end
end

    // Combinational Read
    assign data_out = (mem_read == 1) ? memory[addr[11:2]] : 32'b0;

    // Synchronous Write
    always @(posedge clk) begin
        if(mem_write == 1) memory[addr[11:2]] <= data_in;
    end
endmodule
