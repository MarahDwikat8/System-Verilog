module FullAdder1_tb;

    
    logic [3:0] ina, inb;
    logic       carry_in;
    logic [3:0] sum_out;
    logic       carry_out;

    
    FullAdder1 dut (
        .ina(ina),
        .inb(inb),
        .carry_in(carry_in),
        .sum_out(sum_out),
        .carry_out(carry_out)
    );

    
    initial begin
        $display("Time\tina\tinb\tcin\t|\tsum\tcout");
        $display("--------------------------------------------------");
        $monitor("%0t\t%h\t%h\t%b\t|\t%h\t%b", $time, ina, inb, carry_in, sum_out, carry_out);

        // Test cases
        ina = 4'b0001; inb = 4'b0010; carry_in = 0; #10;
        ina = 4'b1111; inb = 4'b0001; carry_in = 0; #10;
        ina = 4'b1010; inb = 4'b0101; carry_in = 1; #10;
        ina = 4'b1001; inb = 4'b1001; carry_in = 1; #10;

        $finish;
    end

endmodule
