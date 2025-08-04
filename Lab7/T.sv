`timescale 1ns / 1ps

module controller_tb;

  logic [2:0] opcode;
  logic zero;
  logic clk;
  logic res_;

  logic mem_rd;
  logic load_ir;
  logic halt;
  logic inc_pc;
  logic load_ac;
  logic load_pc;
  logic mem_wr;

  // Import the state_t type
  typedef enum logic [2:0] {
    INST_ADDR,
    INST_FETCH,
    INST_LOAD,
    IDLE,
    OP_ADDR,
    OP_FETCH,
    ALU_OP,
    STORE
  } state_t;

  state_t current_state;

  controller dut (
    .opcod(opcode),
    .zero(zero),
    .clk(clk),
    .res_(res_),
    .mem_rd(mem_rd),
    .load_ir(load_ir),
    .halt(halt),
    .inc_pc(inc_pc),
    .load_ac(load_ac),
    .load_pc(load_pc),
    .mem_wr(mem_wr),
    .current_state_debug(current_state)  
  );

  always #5 clk = ~clk;

  initial begin
    $display("Starting controller test...");

    clk = 0;
    res_ = 0;
    opcode = 3'b000;
    zero = 0;

    #10;
    res_ = 1;

 
    opcode = 3'b010; #80;  // ADD
    opcode = 3'b011; #80;  // AND
    opcode = 3'b100; #80;  // XOR
    opcode = 3'b101; #80;  // LDA
    opcode = 3'b111; #80;  // JMP
    opcode = 3'b001; zero = 1; #80;  // SKZ with zero=1
    opcode = 3'b110; #80;  // STO
    opcode = 3'b000; #80;  // HALT

    $display("Finished test.");
    $finish;
  end


  always @(posedge clk) begin
    $display("T=%0t | state=%s | opcode=%b zero=%b | mem_rd=%b load_ir=%b halt=%b inc_pc=%b load_ac=%b load_pc=%b mem_wr=%b",
             $time, current_state.name(), opcode, zero,
             mem_rd, load_ir, halt, inc_pc, load_ac, load_pc, mem_wr);
  end

endmodule
