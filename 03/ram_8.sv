`ifndef and_n2t
    `include "../01/and_n2t.sv"
`endif
`ifndef dmux_8_way
    `include "../01/dmux_8_way.sv"
`endif
`ifndef mux_8_way_16
    `include "../01/mux_8_way_16.sv"
`endif
`ifndef register_n2t
    `include "register_n2t.sv"
`endif
`define ram_8 1

module ram_8(
    input  [15:0] in,
    input  [2:0]  address,
    input         load,
    input         clock,
    output [15:0] out
);

    // Put your code here
    wire [7:0] memory_wire;

    dmux_8_way dmux_8_0(load, 
    address, 
    memory_wire[0], 
    memory_wire[1],
    memory_wire[2],
    memory_wire[3],
    memory_wire[4],
    memory_wire[5],
    memory_wire[6],
    memory_wire[7]
    );

    wire [15:0] memory_out[7:0];

    genvar i;
    generate
        for(i = 0; i < 8; i++) begin
            register_n2t register_16(in, memory_wire[i], clock, memory_out[i]);
        end
    endgenerate

    mux_8_way_16 mux_8_0(
        memory_out[0], 
        memory_out[1],
        memory_out[2],
        memory_out[3],
        memory_out[4],
        memory_out[5],
        memory_out[6],
        memory_out[7],
        address,
        out
    );
    
endmodule
