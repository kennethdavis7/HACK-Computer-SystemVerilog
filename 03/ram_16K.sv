`ifndef ram_4K
    `include "ram_4K.sv"
`endif
`ifndef dmux_4_way
    `include "../01/dmux_4_way.sv"
`endif
`ifndef mux_4_way_16
    `include "../01/mux_4_way_16.sv"
`endif
`define ram_16K 1

module ram_16K(
    input  [15:0] in,
    input  [13:0] address,
    input         load,
    input         clock,
    output [15:0] out
);

    // Put your code here
    wire [3:0] memory_wire;

    dmux_4_way dmux_4_0(load, 
    address[13:12], 
    memory_wire[0], 
    memory_wire[1],
    memory_wire[2],
    memory_wire[3],
    );

    wire [15:0] memory_out[3:0];

    genvar i;
    generate
        for(i = 0; i < 4; i++) begin
            ram_4K ram4K(in, address[11:0], memory_wire[i], clock, memory_out[i]);
        end
    endgenerate

    mux_4_way_16 mux_4_0(
        memory_out[0], 
        memory_out[1],
        memory_out[2],
        memory_out[3],
        address[13:12],
        out
    );

endmodule
