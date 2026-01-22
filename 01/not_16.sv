`ifndef not_n2t
   `include "not_n2t.sv"
`endif
`define not_16 1

module not_16(
    input [15:0] in,
    output [15:0] out
);

    // Put your code here
    genvar i;

    generate
        for(i = 0; i < 16; i++) begin
            not_n2t not_1(in[i], out[i]);
        end
    endgenerate

endmodule
