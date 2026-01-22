`ifndef or_n2t
  `include "or_n2t.sv"
`endif
`define or_8_way 1

module or_8_way(
    input [7:0] in,
    output      out
);

    // Put your code here
    wire [6:0] or_out;
    assign out = or_out[6];

    genvar i;
    generate
      for(i = 0; i < 7; i++) begin
        if (i == 0) begin
          or_n2t or_1(in[0], in[1], or_out[0]);
        end
        else begin
          or_n2t or_1(or_out[i - 1], in[i + 1], or_out[i]);
        end
      end
    endgenerate

    // or_n2t or_0(in[0], in[1], or0);
    // or_n2t or_1(or0, in[2], or1);
    // or_n2t or_2(or1, in[3], or2);
    // or_n2t or_3(or2, in[4], or3);
    // or_n2t or_4(or3, in[5], or4);
    // or_n2t or_5(or4, in[6], or5);
    // or_n2t or_6(or5, in[7], out);


endmodule
