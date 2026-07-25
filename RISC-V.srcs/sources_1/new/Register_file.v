`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/25/2026 08:28:31 AM
// Design Name: 
// Module Name: Register_file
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


module Register_file(
    input clk,
    input we,
    input [4:0] rs1,
    input [4:0] rs2,
    input [4:0] rd,
    input [31:0] write_data,
    output [31:0] rd1,
    output [31:0] rd2
    );
    


reg [31:0] register [31:0];

// Add this block! It is perfectly legal in Vivado and synthesis.
integer i;
initial begin
    for (i = 0; i < 32; i = i + 1) begin
        register[i] = 32'b0;
    end
end

  // 1. Instant Combinational Reads + Hardwired x0 check + Internal Bypass
    assign rd1 = (rs1 == 5'b0) ? 32'b0 : 
                 ((rs1 == rd) && we) ? write_data : 
                 register[rs1];

    assign rd2 = (rs2 == 5'b0) ? 32'b0 : 
                 ((rs2 == rd) && we) ? write_data : 
                 register[rs2];

    // 2. Synchronous Writes (Keep this exactly the same)
    always @(posedge clk) begin
        if(we == 1 && rd != 5'b0) begin // Protect x0 from being written to!
            register[rd] <= write_data;
        end
    end
endmodule
