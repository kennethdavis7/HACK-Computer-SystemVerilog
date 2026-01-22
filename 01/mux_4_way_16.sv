`ifndef mux_16
  `include "mux_16.sv"
`endif
`define mux_4_way_16 1

module mux_4_way_16(
    input  [15:0] a,
    input  [15:0] b,
    input  [15:0] c,
    input  [15:0] d,
    input  [1:0]  select,
    output [15:0] out
);

    // Put your code here
    wire [15:0] mux_ab;
    wire [15:0] mux_cd;
    mux_16 mux16_0(a, b, select[0], mux_ab);
    mux_16 mux16_1(c, d, select[0], mux_cd);
    mux_16 mux16_2(mux_ab, mux_cd, select[1], out);

endmodule
