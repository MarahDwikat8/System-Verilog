module slsr (
  input logic sl,
  input logic sr ,
  input logic [7:0]din,
  input logic  clk,
  input logic reset ,
  output logic [7:0] Q);


  logic [7:0] temp ;
  
  always_ff@(posedge clk or posedge reset) 
    begin 
      if(reset)begin
        Q<=8'b0;
      
      end else if (sl)begin
        temp={Q[6:0],1'b0};
        Q<=temp;
        
      end else if(sr)begin
        temp={1'b0,Q[7:1]};
        Q<=temp;
        
      end else begin 
        Q<=din;
      end
      end 
      
      endmodule 
      
  
  
  