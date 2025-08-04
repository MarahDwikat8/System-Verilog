module prbs(
    input logic clk,
    input logic reset,
    output logic [3:0] rands
);

    logic [3:0] lf;
  wire feedback = lf[1] ^ lf[0];

    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            lf <= 4'b1001;
        end else begin
             lf <= {feedback, lf[3:1]};
        end
    end

    assign rands = lf;

endmodule