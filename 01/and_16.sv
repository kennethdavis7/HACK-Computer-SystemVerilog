`ifndef and_n2t
  `include "and_n2t.sv"
`endif
`define and_16 1

module and_16(
   input [15:0] a,
   input [15:0] b,
   output [15:0] out
);

    // Put your code here
    genvar i;

    generate
      for(i = 0; i < 16; i++) begin
        and_n2t and_1 (a[i], b[i], out[i]);
      end
    endgenerate

endmodule
