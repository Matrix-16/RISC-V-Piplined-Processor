`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/30/2026 11:26:36 AM
// Design Name: 
// Module Name: RISCV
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


module RISCV(
    input clk,
    input rst
);

    // ==========================================
    // 0. GLOBAL WIRES (Hazard & Forwarding)
    // ==========================================
    wire stall_PC, stall_IF_ID, flush_IF_ID, flush_ID_EX;
    wire [1:0] ForwardA, ForwardB;
    
    // Branching trigger AND gate (Ensures we only flush if the instruction IS a branch AND the condition is met)
    wire Branch_E, take_branch_E, Actual_Flush;
    assign Actual_Flush = Branch_E & take_branch_E;

    // ==========================================
    // 1. INSTRUCTION FETCH STAGE (IF)
    // ==========================================
    wire [31:0] PC_Next, PC_F, PC_Plus4_F, Instr_F;
    wire [31:0] Branch_Target_E; 

    // PC Multiplexer (Branch Target vs PC+4)
    assign PC_Next = (Actual_Flush) ? Branch_Target_E : PC_Plus4_F;
    
    // PC + 4 Adder
    assign PC_Plus4_F = PC_F + 32'd4;

    Program_counter pc_inst (
        .clk(clk),
        .rst(rst),
        .Stall(stall_PC),
        .next_PC(PC_Next),
        .PC(PC_F)
    );

    Instruction_Mem imem_inst (
        .addr(PC_F),           // Assumes you fixed the byte-alignment division inside the module
        .data(Instr_F)
    );

    // ==========================================
    // 2. INSTRUCTION DECODE STAGE (ID)
    // ==========================================
    wire [31:0] PC_D, Instr_D;
    wire [31:0] rs1_data_D, rs2_data_D, Imm_D;
    wire [3:0] ALU_op_D;
    wire RegWrite_D, Result_src_D, MEM_read_D, MEM_write_D, ALUsrc_D, Branch_D;

    IF_ID_Register if_id_reg (
        .clk(clk), .rst(rst),
        .PC(PC_F), .Instruction(Instr_F),
        .Stall(stall_IF_ID), .Flush(flush_IF_ID), 
        .PC_ID(PC_D), .Instr_ID(Instr_D)
    );

    Control_Unit ctrl_unit (
        .opcode(Instr_D[6:0]), .func3(Instr_D[14:12]), .func7(Instr_D[31:25]),
        .ALU_op(ALU_op_D), .MEM_read(MEM_read_D), .MEM_write(MEM_write_D),
        .RegWrite(RegWrite_D), .ALUsrc(ALUsrc_D), .Result_src(Result_src_D), .Branch(Branch_D)
    );

    // Write-Back stage signals routed back to the Register File
    wire RegWrite_W;
    wire [4:0] rd_addr_W;
    wire [31:0] Result_W;

    Register_file reg_file (
        .clk(clk),
        .we(RegWrite_W),
        .rs1(Instr_D[19:15]), .rs2(Instr_D[24:20]), .rd(rd_addr_W),
        .write_data(Result_W),
        .rd1(rs1_data_D), .rd2(rs2_data_D) 
    );

    Imm_Gen imm_gen (
        .Instruction(Instr_D),
        .Immediate(Imm_D)
    );

    // ==========================================
    // 3. EXECUTE STAGE (EX)
    // ==========================================
    wire RegWrite_E, Result_src_E, MEM_read_E, MEM_write_E, ALUsrc_E;
    wire [3:0] ALU_op_E;
    wire [2:0] func3_E;       // Passed through the updated pipeline register
    wire [31:0] PC_E, rs1_data_E, rs2_data_E, Imm_E;
    wire [4:0] rs1_addr_E, rs2_addr_E, rd_addr_E;
    wire [31:0] ALU_Result_E;

    ID_EX_Register id_ex_reg (
        .clk(clk), .rst(rst), .Flush(flush_ID_EX),
        
        // Control & Instruction inputs
        .RegWrite(RegWrite_D), .Result_src(Result_src_D), 
        .MEM_read(MEM_read_D), .MEM_write(MEM_write_D), 
        .ALU_op(ALU_op_D), .ALUsrc(ALUsrc_D), .Branch(Branch_D),
        .func3(Instr_D[14:12]),  // Assumes you added this port to the module!
        
        // Data & Address inputs
        .rs1_data(rs1_data_D), .rs2_data(rs2_data_D), .Imm_out(Imm_D),
        .rs1_addr(Instr_D[19:15]), .rs2_addr(Instr_D[24:20]), .rd_addr(Instr_D[11:7]),
        .PC_ID(PC_D),
        
        // Control & Instruction outputs
        .RegWrite_EX(RegWrite_E), .Result_src_EX(Result_src_E), 
        .MEM_read_EX(MEM_read_E), .MEM_write_EX(MEM_write_E), 
        .Branch_EX(Branch_E), .ALU_op_EX(ALU_op_E), .ALUsrc_EX(ALUsrc_E),
        .func3_EX(func3_E),      // Assumes you added this port to the module!
        
        // Data & Address outputs
        .PC_EX(PC_E), .rs1_data_EX(rs1_data_E), .rs2_data_EX(rs2_data_E), .Imm_EX(Imm_E),
        .rs1_addr_EX(rs1_addr_E), .rs2_addr_EX(rs2_addr_E), .rd_addr_EX(rd_addr_E)
    );

    // Forwarding Multiplexers
    wire [31:0] ForwardA_val, ForwardB_val;
    wire [31:0] ALU_Result_M; // Brought back from MEM stage
    
    assign ForwardA_val = (ForwardA == 2'b10) ? ALU_Result_M :
                          (ForwardA == 2'b01) ? Result_W : rs1_data_E;
                          
    assign ForwardB_val = (ForwardB == 2'b10) ? ALU_Result_M :
                          (ForwardB == 2'b01) ? Result_W : rs2_data_E;

    // ALU Source 2 MUX (Immediate vs Forwarded Register 2)
    wire [31:0] ALU_in2;
    assign ALU_in2 = (ALUsrc_E) ? Imm_E : ForwardB_val;

    // Branch Target Adder
    assign Branch_Target_E = PC_E + Imm_E;

    wire dummy_zero; // Ignored, as we use the dedicated Branch Logic module instead
    ALU alu_inst (
        .a(ForwardA_val), .b(ALU_in2), .sel(ALU_op_E),
        .result(ALU_Result_E), .zero(dummy_zero)
    );

    Branch_Logic branch_logic_inst (
        .branch_type(func3_E), 
        .rs1_val(ForwardA_val), .rs2_val(ForwardB_val),
        .take_branch(take_branch_E)
    );

    // ==========================================
    // 4. MEMORY STAGE (MEM)
    // ==========================================
    wire RegWrite_M, Result_src_M, MEM_read_M, MEM_write_M;
    wire [31:0] WriteData_M, ReadData_M;
    wire [4:0] rd_addr_M;

    EX_MEM_Register ex_mem_reg (
        .clk(clk), .rst(rst),
        .RegWrite_EX(RegWrite_E), .Result_src_EX(Result_src_E), 
        .MEM_read_EX(MEM_read_E), .MEM_write_EX(MEM_write_E),
        .ALU_result(ALU_Result_E), .WriteData(ForwardB_val), .rd_addr_EX(rd_addr_E),
        
        .RegWrite_MEM(RegWrite_M), .Result_src_MEM(Result_src_M),
        .MEM_read_MEM(MEM_read_M), .MEM_write_MEM(MEM_write_M),
        .ALU_result_MEM(ALU_Result_M), .WriteData_MEM(WriteData_M), .rd_addr_MEM(rd_addr_M)
    );

    Memory data_mem (
        .clk(clk),
        .mem_write(MEM_write_M), .mem_read(MEM_read_M),
        .addr(ALU_Result_M), .data_in(WriteData_M),
        .data_out(ReadData_M)
    );

    // ==========================================
    // 5. WRITE-BACK STAGE (WB)
    // ==========================================
    wire Result_src_W;
    wire [31:0] ALU_Result_W, ReadData_W;

    MEM_WB_Register mem_wb_reg (
        .clk(clk), .rst(rst),
        .RegWrite_MEM(RegWrite_M), .Result_src_MEM(Result_src_M),
        .ALU_result_MEM(ALU_Result_M), .ReadData(ReadData_M), .rd_addr_MEM(rd_addr_M),
        
        .RegWrite_WB(RegWrite_W), .Result_src_WB(Result_src_W),
        .ALU_result_WB(ALU_Result_W), .ReadData_WB(ReadData_W), .rd_addr_WB(rd_addr_W)
    );

    // Final Result MUX
    assign Result_W = (Result_src_W) ? ReadData_W : ALU_Result_W;

    // ==========================================
    // 6. HAZARD & FORWARDING UNITS
    // ==========================================
    Hazard_Unit hazard_unit (
        .take_branch(Actual_Flush), 
        .rs1_ID(Instr_D[19:15]), .rs2_ID(Instr_D[24:20]),
        .rd_EX(rd_addr_E), .MemRead_EX(MEM_read_E),
        
        .flush_IF_ID(flush_IF_ID),
        .stall_PC(stall_PC), .stall_IF_ID(stall_IF_ID),
        .flush_ID_EX(flush_ID_EX)
    );

    Forwarding_unit fw_unit (
        .rs1_EX(rs1_addr_E), .rs2_EX(rs2_addr_E),
        .rd_MEM(rd_addr_M), .regwrite_MEM(RegWrite_M),
        .rd_WB(rd_addr_W), .regwrite_WB(RegWrite_W),
        
        .ForwardA(ForwardA), .ForwardB(ForwardB)
    );

endmodule