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

module controller(
  input logic [2:0] opcod,
  input logic zero,
  input logic clk,
  input res_,

  output logic mem_rd,
  output logic load_ir,
  output logic halt,
  output logic inc_pc,
  output logic load_ac,
  output logic load_pc,
  output logic mem_wr,

  output state_t current_state_debug 
);

  timeunit 1ns;
  timeprecision 1ns;

  state_t current_state, next_state;

  always_ff @(posedge clk or negedge res_) begin 
    if (!res_)
      current_state <= INST_ADDR;
    else
      current_state <= next_state;
  end 

  always_comb begin
    unique case (current_state)
      INST_ADDR  : next_state = INST_FETCH;
      INST_FETCH : next_state = INST_LOAD;
      INST_LOAD  : next_state = IDLE;
      IDLE       : next_state = OP_ADDR;
      OP_ADDR    : next_state = OP_FETCH;
      OP_FETCH   : next_state = ALU_OP;
      ALU_OP     : next_state = STORE;
      STORE      : next_state = INST_ADDR;
      default    : next_state = INST_ADDR;
    endcase
  end

  always_comb begin 
    mem_rd   = 0;
    load_ir  = 0;
    halt     = 0;
    inc_pc   = 0;
    load_ac  = 0;
    load_pc  = 0;
    mem_wr   = 0;

    unique case (current_state)
      INST_ADDR: ; 
      
      INST_FETCH: mem_rd = 1;
      
      INST_LOAD: begin
        mem_rd = 1;
        load_ir = 1;
      end
      
      IDLE: begin
        mem_rd = 1;
        load_ir = 1;
      end
      
      OP_ADDR: begin
        if (opcod == 3'b000)
          halt = 1;
        inc_pc = 1;
      end
      
      OP_FETCH: begin
        if (opcod == 3'b010 || opcod == 3'b011 || opcod == 3'b100 || opcod == 3'b101)
          mem_rd = 1;
      end
      
      ALU_OP: begin
        if (opcod == 3'b010 || opcod == 3'b011 || opcod == 3'b100 || opcod == 3'b101) begin
          mem_rd = 1;
          load_ac = 1;
        end else if (opcod == 3'b001 && zero) begin
          inc_pc = 1;
        end else if (opcod == 3'b111) begin
          load_pc = 1;
        end
      end
      
      STORE: begin
        if (opcod == 3'b010 || opcod == 3'b011 || opcod == 3'b100 || opcod == 3'b101) begin
          mem_rd = 1;
          load_ac = 1;
        end else if (opcod == 3'b111) begin
          load_pc = 1;
          inc_pc = 1;
        end else if (opcod == 3'b110) begin
          mem_wr = 1;
        end
      end
      default: ;
    endcase
  end

  assign current_state_debug = current_state;

endmodule
