`timescale 1ns / 1ps

module decode_tb();
  reg clk;
  reg rst;

  reg wb_reg_write;
  reg [4:0] wb_write_reg_location;
  reg [31:0] mem_wb_write_data;
  reg [31:0] if_id_instr;
  reg [31:0] if_id_npc;

  wire [1:0] id_ex_wb;
  wire [2:0] id_ex_mem;
  wire [3:0] id_ex_execute;
  wire [31:0] id_ex_npc;
  wire [31:0] id_ex_readdat1;
  wire [31:0] id_ex_readdat2;
  wire [31:0] id_ex_sign_ext;
  wire [4:0] id_ex_instr_bits_20_16;
  wire [4:0] id_ex_instr_bits_15_11;
  
  decode dut(
            //inputs
            .clk(clk),
            .rst(rst),
            .wb_reg_write(wb_reg_write),
            .wb_write_reg_location(wb_write_reg_location),
            .mem_wb_write_data(mem_wb_write_data),
            .if_id_instr(if_id_instr),
            .if_id_npc(if_id_npc),
            
            //outputs
            .id_ex_wb(id_ex_wb),
            .id_ex_mem(id_ex_mem),
            .id_ex_execute(id_ex_execute),
            .id_ex_npc(id_ex_npc),
            .id_ex_readdat1(id_ex_readdat1),
            .id_ex_readdat2(id_ex_readdat2),
            .id_ex_sign_ext(id_ex_sign_ext),
            .id_ex_instr_bits_20_16(id_ex_instr_bits_20_16),
            .id_ex_instr_bits_15_11(id_ex_instr_bits_15_11)
            );
            
  always #5 clk = ~clk;
  
  initial begin
    // Initialize
    clk = 0;
    rst = 1;
    wb_reg_write = 0;
    wb_write_reg_location = 0;
    mem_wb_write_data = 0;
    if_id_instr = 0;
    if_id_npc = 0;
    
    // Release reset
    #5;
    rst = 0;
    
    // Test 1: R-format (add $t0, $t1, $t2)
    // opcode=000000, rs=8, rt=9, rd=10, shamt=0, funct=100000
    // WB=10, M=000, EX=1100
    // npc=1
    #20;
    if_id_instr = {6'b000000, 5'd8, 5'd9, 5'd10, 5'd0, 6'b100000};
    if_id_npc   = 32'h0000_0001;
    
    // Test 2: I-format (lw $t0, 4($t1))
    // opcode=100011, rs=9, rt=8, imm=4
    // WB=11, M=010, EX=0001
    // npc=2
    //reg_write=1, reg_write_location=8, write_data=15;
    #20;
    wb_reg_write = 1;
    wb_write_reg_location = 5'd8;
    mem_wb_write_data = 32'd15;
    if_id_instr = {6'b100011, 5'd9, 5'd8, 16'd4};
    if_id_npc   = 32'h0000_0002;

    // Test 3: I-format (sw $s0 4($t2))
    // opcode=101011, rs=10, rt=16, imm=4
    // WB=00, M=001, EX=0001
    // npc=3
    #20;
    wb_reg_write = 0;
    wb_write_reg_location = 0;
    mem_wb_write_data = 0;
    if_id_instr = {6'b101011, 5'd10, 5'd16, 16'd4};
    if_id_npc   = 32'h0000_0003;
    
    // Test 4: I-format (beq $s1, $s2, 25)
    // opcode=000100, rs=17, rt=18, imm=25
    // WB=00, M=100, EX=0010
    // npc=4
    #20;
    if_id_instr = {6'b000100, 5'd17, 5'd18, 16'd25};
    if_id_npc   = 32'h0000_0004;
    
    #20;
    
    $finish;
  end

endmodule
