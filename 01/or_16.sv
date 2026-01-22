`ifndef or_n2t
  `include "or_n2t.sv"
`endif
`define or_16 1

module or_16(
    input[15:0] a,
    input[15:0] b,
    output[15:0] out
);

    // Put your code here
    genvar i;

    generate
      for(i = 0; i < 16; i++) begin
        or_n2t or_1 (a[i], b[i], out[i]);
      end
    endgenerate

endmodule
