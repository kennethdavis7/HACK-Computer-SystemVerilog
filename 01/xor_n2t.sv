`ifndef and_n2t
  `include "and_n2t.sv"
`endif
`define xor_n2t 1

module xor_n2t(input a, input b, output out);

    // Put your code here
    wire not_a;
    wire not_b;
    wire not_a_and_b;
    wire not_b_and_a;

    not_n2t not0(a, not_a);
    not_n2t not1(b, not_b);

    and_n2t and0(not_a, b, not_a_and_b);
    and_n2t and1(not_b, a, not_b_and_a);

    or_n2t or0(not_a_and_b, not_b_and_a, out);

endmodule