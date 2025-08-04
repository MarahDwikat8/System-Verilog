module testbench;
  Reg #(8) reg1;
  SLR #(8) slr;
  SRR #(8) srr;

  initial begin
    reg1 = new(8'b01010110);
    $display("Initial data: %08b", reg1.get_data());

    reg1.load(8'b11110000);
    $display("Data after loading: %08b", reg1.get_data());

    slr = new(8'b11001100);
    $display("Initial data (SLR): %08b", slr.get_data());

    slr.ShiftLeft();
    $display("Data after ShiftLeft: %08b", slr.get_data());

    srr = new(8'b11001100);
    $display("Initial data (SRR): %08b", srr.get_data());

    srr.ShiftRight();
    $display("Data after ShiftRight: %08b", srr.get_data());

    $display("Total instances of Reg: %d", Reg#(8)::get_count());
    $display("Count via SLR: %0d", SLR#(8)::get_count());
    $display("Count via SRR: %0d", SRR#(8)::get_count());
  end
endmodule