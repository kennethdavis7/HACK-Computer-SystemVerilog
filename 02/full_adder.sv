`ifndef half_adder
  `include "half_adder.sv"
`endif
`define full_adder 1

module full_adder(
    input  a,
    input  b,
    input  c,
    output carry,
    output sum
);

    // Put your code here
    wire half0_sum, half0_carry, half1_carry;
    half_adder half0(a, b, half0_carry, half0_sum);
    half_adder half1(half0_sum, c, half1_carry, sum);
    or_n2t or0(half1_carry, half0_carry, carry);

endmodule
