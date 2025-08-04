
class Reg #(parameter int DATA_WIDTH =8);
  logic [DATA_WIDTH-1:0] data;
  static int count = 0;


  function new(logic [DATA_WIDTH-1:0] initial_value ='0);
    data = initial_value;
    count++;
  endfunction

  function void load(logic [DATA_WIDTH-1:0] value);
    data = value;
  endfunction

  function logic [DATA_WIDTH-1:0] get_data();
    return data;
  endfunction

  static function int get_count();
    return count;
  endfunction
endclass



class SLR #(parameter int DATA_WIDTH =8) extends Reg#(DATA_WIDTH);
  function new(logic [DATA_WIDTH-1:0] initial_value ='0);
    super.new(initial_value);
  endfunction

  function void ShiftLeft();
    data = data << 1;
  endfunction
endclass

class SRR#(parameter int DATA_WIDTH=8) extends Reg#(DATA_WIDTH);
  function new(logic [DATA_WIDTH-1:0] initial_value = '0);
    super.new(initial_value);
  endfunction

  function void ShiftRight();
    data = data >> 1;
  endfunction
endclass