module testslsr;

   
    logic sl;
    logic sr;
    logic clk;
    logic reset;
    logic [7:0] din;

    
    logic [7:0] Q;

   
    slsr DUT (
        .sl(sl),
        .sr(sr),
        .clk(clk),
        .reset(reset),
        .din(din),
        .Q(Q)
    );

  
    initial begin
        clk = 0;
        forever #5 clk = ~clk; 
    end

    
    initial begin
        
        reset = 1;
        sl = 0;
        sr = 0;
        din = 8'b00000000;

        
        $dumpfile("dump.vcd");
        $dumpvars;

       
        #10 reset = 0;

        
        din = 8'b11111111; 
        #10; 
        $display("After loading din: Q = %b", Q);

        
        sl = 1;
        #10; 
        $display("After shift left: Q = %b", Q);

       
        sl = 0;
        sr = 1;
        #10;
        $display("After shift right: Q = %b", Q);

        $finish; 
    end
endmodule