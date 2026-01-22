`ifndef inc_16
    `include "../02/inc_16.sv"
`endif
`ifndef mux_16
    `include "../01/mux_16.sv"
`endif
`ifndef or_n2t
    `include "../01/or_n2t.sv"
`endif
`ifndef register_n2t
    `include "register_n2t.sv"
`endif
`define pc 1

module pc(
    input  [15:0] in,
    input         load,
    input         inc,
    input         reset,
    input         clk,
    output [15:0] out
);

    // Put your code here
    wire [15:0] inc_out, mux_16_0_out, mux_16_1_out, mux_16_2_out;
    inc_16 inc_16_1(out, inc_out);
    mux_16 mux_16_0(out, inc_out, inc, mux_16_0_out);
    mux_16 mux_16_1(mux_16_0_out, in, load, mux_16_1_out);
    mux_16 mux_16_2(mux_16_1_out, 16'b0000000000000000, reset, mux_16_2_out);
    register_n2t counter(mux_16_2_out, 1'b1, clk, out);


endmodule