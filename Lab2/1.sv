module reg16bit (
  input logic [15:0] wdata,
  input logic sel,
  input logic wr ,
  input clk,
  input reset,
  input logic [1:0] addr,
  
  
  output logic [15:0] rdata
    
);
  
  logic [15:0] memory [3:0];
  
  
  
 
  always_ff@(posedge clk or posedge reset) begin
    
    if(reset) begin
      for(int i= 0 ; i<4 ; i++) begin
        memory[i]<=16'b0;
      end
      rdata <= 16'b0;
    end
    
    else if(sel) begin
      if(wr)begin//write 
        memory[addr] <= wdata;
      end
      else  begin//else read
        rdata<=memory[addr];
      end
        
    end
    
  end

endmodule