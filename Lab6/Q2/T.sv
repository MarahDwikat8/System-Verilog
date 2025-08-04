
module testbench;
  
  Calculator cal;
   real a;
   real b;
   real r_add,r_sub,r_div,r_mul,r_power;
  
  initial begin 
    cal=new();
    
    a = 10.0;
    b = 2.0;
   
    fork 
      cal.add(a,b, r_add);
      cal.sub(a,b,r_sub);
      cal.mul(a,b,r_mul);
      cal.div(a,b,r_div);
      cal.power(a, b, r_power);
    join
    
    $display("the result of add:%0f",r_add);
    $display("the result of sub:%0f",r_sub);
    $display("the result of mul:%0f",r_mul);
    $display("the result of div:%0f",r_div);
    $display("the result of power:%0f",r_power);
    
  end
  
  
endmodule 

