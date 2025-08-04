module DFF(
    input logic d,        
    input logic clear,        
    input logic preset,         
    input logic clk,    
    output logic Q
 
);

  always_ff@(posedge clk or posedge clear or posedge preset) begin
    
    if(clear) begin
      Q<=1'b0;
    end
    else if (preset) begin
      Q<= 1'b1;
    end
    
    else begin
      Q<=d;
    end
       
    end
endmodule