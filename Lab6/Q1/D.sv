class Calculator;
  
  // Constructor
  function new();
  endfunction 
  
  function real add(real a, real b);
    return a + b;
  endfunction 
  
  function real sub(real a, real b);
    return a - b;
  endfunction 
  
  function real mul(real a, real b);
    return a * b;
  endfunction 
  
  function real div(real a, real b);
    if (b != 0) begin
      return a / b;
    end else begin 
      $display("error: Division by zero");
      return 0;
    end 
  endfunction
  
  //a=base
  //b=exp
  
  static function real power(real base, real exp);
    real result=1.0;
    for(int i=0;i<exp;i++)begin
      result*=base;
    end
    return result;
    
  endfunction 
  
endclass

