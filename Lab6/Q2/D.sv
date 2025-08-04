class Calculator;

  // Constructor
  function new();
  endfunction 

  task  add(input real a, input real b, output real result);
    #10;
    result = a + b;
  endtask

  task sub(input real a, input real b, output real result);
    #10;
    result = a - b;
  endtask

  task  mul(input real a, input real b, output real result);
    #10;
    result = a * b;
  endtask

  task div(input real a, input real b, output real result);
    #10;
    if (b != 0)
      result = a / b;
    else begin
      $display("error: Division by zero");
      result = 0;
    end
  endtask

  static task  power(input real base, input real exp, output real result);
    result = 1.0;
    #10;
    for (int i = 0; i < exp; i++)
      result *= base;
  endtask

endclass
