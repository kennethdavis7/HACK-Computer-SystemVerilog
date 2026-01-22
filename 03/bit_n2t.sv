`ifndef mux
    `include "../01/mux.sv"
`endif
`ifndef dff
    `include "dff.sv"
`endif
`define bit_n2t 1

module bit_n2t(
    input  in,
    input  load,
    input  clk,
    output out
);

    // Put your code here
    wire in_dff;
    mux mux_0(out, in, load, in_dff);
    dff dff_0(in_dff, clk, out);

endmodule
