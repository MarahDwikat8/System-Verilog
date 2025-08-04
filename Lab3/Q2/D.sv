module FullAdder1 (
    input logic [3:0] ina,        
    input logic [3:0] inb,        
    input logic carry_in,         
    output logic [3:0] sum_out,    
    output logic carry_out         
);

    always_comb begin
        logic [4:0] temp; 
        temp = ina + inb + carry_in;
        sum_out = temp[3:0];
        carry_out = temp[4];
    end
endmodule