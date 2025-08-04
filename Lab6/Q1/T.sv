
module testbench;
  
  Calculator cal;
   real a;
   real b;
  initial begin 
    cal=new();
    
    a = 10.0;
    b = 2.0;
   
    $display("the result of add:%0f",cal.add(a,b));
    $display("the result of sub:%0f",cal.sub(a,b));
    $display("the result of mul:%0f",cal.mul(a,b));
    $display("the result of div:%0f",cal.div(a,b));
    $display("the result of power:%0f",Calculator::power(a,b));
    
  end
  
  
endmodule
