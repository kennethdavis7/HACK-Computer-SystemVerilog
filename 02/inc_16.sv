`ifndef half_adder
  `include "half_adder.sv"
`endif
`ifndef add_16
  `include "add_16.sv"
`endif

`define inc_16 1

module inc_16(input [15:0] in, output [15:0] out);

    // Put your code here 
    add_16 add(in, 16'b0000000000000001, out);

endmodule