`ifndef full_adder
   `include "full_adder.sv"
`endif
`define add_16 1

module add_16(
    input  [15:0] a,
    input  [15:0] b,
    output [15:0] out
);

    // Put your code here
    wire [15:0] carry;

    genvar i;
    generate
        for (i = 0; i < 16; i = i + 1) begin
            if (i == 0) begin
                full_adder fa (
                    .a(a[i]),
                    .b(b[i]),
                    .c(1'b0),
                    .carry(carry[i]),
                    .sum(out[i])
                );
            end else begin
                full_adder fa (
                    .a(a[i]),
                    .b(b[i]),
                    .c(carry[i-1]),
                    .carry(carry[i]),
                    .sum(out[i])
                );
            end
        end
    endgenerate
endmodule