`ifndef or_8_way
  `include "../01/or_8_way.sv"
`endif
`ifndef mux_16
  `include "../01/mux_16.sv"
`endif
`ifndef add_16
  `include "add_16.sv"
`endif
`ifndef and_16
  `include "../01/and_16.sv"
`endif
`ifndef not_16
  `include "../01/not_16.sv"
`endif
`define alu 1

module alu(
    input  [15:0] x,
    input  [15:0] y,
    input         zx,
    input         nx,
    input         zy,
    input         ny,
    input         f,
    input         no,
    output [15:0] out,
    output        zr,
    output        ng
);
   
       // Put your code here
      assign ng = out[15];

      wire [15:0] mux2_1_0_out, mux2_1_1_out, not_0_out, not_1_out, x_in, y_in, and_0_out, add_0_out, mux_2_1_4_out;
      mux_16 mux2_1_0(x, 16'b0000000000000000, zx, mux2_1_0_out);
      mux_16 mux2_1_1(y, 16'b0000000000000000, zy, mux2_1_1_out);

      not_16 not_0(mux2_1_0_out, not_0_out);
      not_16 not_1(mux2_1_1_out, not_1_out);
      
      mux_16 mux2_1_2(mux2_1_0_out, not_0_out, nx, x_in);
      mux_16 mux2_1_3(mux2_1_1_out, not_1_out, ny, y_in);

      and_16 and_0(x_in, y_in, and_0_out);
      add_16 add_0(x_in, y_in, add_0_out);

      mux_16 mux_2_1_4(and_0_out, add_0_out, f, mux_2_1_4_out);

      genvar i;
      generate
        for(i = 0; i < 16; i++) begin
          xor_n2t xor0(mux_2_1_4_out[i], no, out[i]);
        end
      endgenerate

      wire or_8_0_out, or_8_1_out, or_16_out;

      or_8_way or_8_0(out[7:0], or_8_0_out);
      or_8_way or_8_1(out[15:8], or_8_1_out);
      or_n2t or_1_0(or_8_0_out, or_8_1_out, or_16_out);
      not_n2t zero(or_16_out, zr);

endmodule
