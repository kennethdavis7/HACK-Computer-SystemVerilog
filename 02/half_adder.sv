`ifndef xor_n2t
  `include "../01/xor_n2t.sv"
`endif
`define half_adder 1

module half_adder(
    input  a,
    input  b,
    output carry,
    output sum
);

    // Put your code here
    xor_n2t xor0(a, b, sum);
    and_n2t and0(a, b, carry);

endmodule