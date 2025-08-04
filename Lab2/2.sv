module test_reg16bit;
  
  logic [15:0] wdata;
  logic sel ;
  logic wr;
  logic clk;
  logic reset;
  logic [1:0] addr;
  logic [15:0] rdata;
  
  reg16bit DUT(
    .wdata(wdata),
    .sel(sel),
    .wr(wr),
    .clk(clk),
    .reset(reset),
    .addr(addr),
    .rdata(rdata)
    
  
  );
  
  initial begin 
    clk=0;
    forever #5 clk=~clk;
  end
  
  initial begin
     
    $dumpfile("dump.vcd");
    $dumpvars;
    
    
    reset=1;
    wdata=16'h0000;
    sel=0;
    wr=0;
    addr=2'b00;
    
    
    #10 reset =0;
    
    //write at address 0
    sel=1;
    wr=1;
    addr=2'b00;
    wdata=16'hB1B1;
    #10;
    wr=0;
    #10
    $display("Read from address 0: %h",rdata);
    
    //write at address 1
    sel=1;
    wr=1;
    addr=2'b01;
    wdata=16'hA2A2;
    #10;
    wr=0;
    #10
    $display("Read from address 1: %h",rdata);
    
    reset=1;
    
    #10 reset =0;
    
    //read from address 0
    sel=1;
    wr=0;
    addr=2'b00;
    #10;
    $display("Read after reset from address 0: %h",rdata);
    
    
    $finish;
  end 
        
endmodule


