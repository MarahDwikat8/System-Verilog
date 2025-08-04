module DFF_tb;


  logic d, clear, preset, clk;
  logic Q;

 
  DFF dut (
    .d(d),
    .clear(clear),
    .preset(preset),
    .clk(clk),
    .Q(Q)
  );


  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end


  initial begin
    $display("Time\t clk clear preset d | Q");
    $monitor("%0t\t %b    %b     %b      %b | %b", $time, clk, clear, preset, d, Q);

    clear = 0;
    preset = 0;
    d = 0;
    #2;

    // Test asynchronous clear
    clear = 1; #2;
    clear = 0; #8;

    // Test asynchronous preset
    preset = 1; #2;
    preset = 0; #8;

    // Test normal DFF behavior
    d = 1; #10;  // rising edge of clk at #10
    d = 0; #10;
    d = 1; #10;

    // Test priority: clear and preset both active (clear should win)
    clear = 1;
    preset = 1; #2;
    clear = 0;
    preset = 0; #10;

    $finish;
  end

endmodule
