`ifndef dmux_4_way
  `include "dmux_4_way.sv"
`endif
`define dmux_8_way 1

module dmux_8_way(
    input       in,
    input [2:0] select,
    output      a,
    output      b,
    output      c,
    output      d,
    output      e,
    output      f,
    output      g,
    output      h
);

    // Put your code here
    wire dmux2_0, dmux2_1;
    dmux dmux_2_0(in, select[2], dmux2_0, dmux2_1);
    dmux_4_way dmux_4_0(dmux2_0, select[1:0], a, b, c, d);
    dmux_4_way dmux_4_1(dmux2_1, select[1:0], e, f, g, h);

endmodule
