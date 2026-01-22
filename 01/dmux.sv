`ifndef and_n2t
  `include "and_n2t.sv"
`endif
`define dmux 1

module dmux(
    input  in,
    input  select,
    output a,
    output b
);

    // Put your code here
    wire not_s;
    
    not_n2t not0(select, not_s);

    and_n2t and0(not_s, in, a);
    and_n2t and1(select, in, b);

endmodule
