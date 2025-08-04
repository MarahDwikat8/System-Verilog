module FullAdder1_tb;

 
  logic [3:0] a, b;
  logic cin;
  logic [3:0] sum;
  logic cout;

 
  FullAdder1 dut (
    .ina(a),
    .inb(b),
    .carry_in(cin),
    .sum_out(sum),
    .carry_out(cout)
  );

  initial begin
    
    $display("Time\t a\t b\t cin\t | sum\t cout");
    $display("------------------------------------------------");
    $monitor("%0t\t %h\t %h\t %b\t | %h\t %b", $time, a, b, cin, sum, cout);

    // Test vector 1: 3 + 2 + 0
    a = 4'd3; b = 4'd2; cin = 0;
    #10;

    // Test vector 2: 7 + 8 + 0
    a = 4'd7; b = 4'd8; cin = 0;
    #10;

    // Test vector 3: 15 + 1 + 0 (should cause carry)
    a = 4'd15; b = 4'd1; cin = 0;
    #10;

    // Test vector 4: 10 + 5 + 1
    a = 4'd10; b = 4'd5; cin = 1;
    #10;

    // Test vector 5: 0 + 0 + 1
    a = 4'd0; b = 4'd0; cin = 1;
    #10;

    $finish;
  end

endmodule
