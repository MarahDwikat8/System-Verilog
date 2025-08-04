module FullAdder1 (
    input  logic [3:0] ina,        
    input  logic [3:0] inb,        
    input  logic       carry_in,         
    output logic [3:0] sum_out,    
    output logic       carry_out         
);

    
    logic [4:0] full_sum;

    
    assign full_sum = ina + inb + carry_in;

    
    assign sum_out = full_sum[3:0];
    assign carry_out = full_sum[4];

endmodule
