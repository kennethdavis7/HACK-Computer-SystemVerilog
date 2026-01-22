`ifndef ram_8
    `include "ram_8.sv"
`endif
`define ram_64 1

module ram_64(
    input  [15:0] in,
    input  [5:0]  address,
    input         load,
    input         clock,
    output [15:0] out
);

    // Put your code here
    wire [7:0] memory_wire;

    dmux_8_way dmux_8_0(load, 
    address[5:3], 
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
            ram_8 ram8(in, address[2:0], memory_wire[i], clock, memory_out[i]);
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
        address[5:3],
        out
    );

endmodule
