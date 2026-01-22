`ifndef dmux
  `include "dmux.sv"
`endif
`define dmux_4_way 1

module dmux_4_way(
    input       in,
    input [1:0] sel,
    output      a,
    output      b,
    output      c,
    output      d
);

    // Put your code here
    wire dmux_ab;
    wire dmux_cd;

    dmux dmux0(in, sel[1], dmux_ab, dmux_cd);
    dmux dmux1(dmux_ab, sel[0], a, b);
    dmux dmux2(dmux_cd, sel[0], c, d);

endmodule
