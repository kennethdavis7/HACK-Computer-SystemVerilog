`ifndef and_n2t
  `include "and_n2t.sv"
`endif
`define mux 1

module mux(
    input  a,
    input  b,
    input  select,
    output out
);

    // Put your code here
    wire not_s;
    wire not_s_and_a;
    wire s_and_b;

    not_n2t not0(select, not_s);

    and_n2t and0(not_s, a, not_s_and_a);
    and_n2t and1(select, b, s_and_b);

    or_n2t or0(not_s_and_a, s_and_b, out);

endmodule
