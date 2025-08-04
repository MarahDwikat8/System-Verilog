
module testprbs;
  logic clk ;
  logic reset ;
  
  logic [3:0] rands ;
  
  
  
  prbs DUT (
    .clk(clk),
    .reset(reset),
    .rands(rands)
  
  );
  
  int errors =0;
  
  
   initial begin 
    clk=0;
    forever #5 clk= ~clk;
    end 
  
  
  initial begin 
    
    $dumpfile("dump.vcd");
        $dumpvars;

    reset =1;
    #10 reset =0;
    for (int i = 0 ; i < 16 ; i++)begin
      #10
      $display ("Cycle %0d :Output %b",i,rands);
    end
      $finish;
  end
endmodule



 