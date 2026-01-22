`include "../02/alu.sv"
`include "../03/pc.sv"
`ifndef and_16
  `include "../01/and_16.sv"
`endif

module cpu(
    input  [15:0] inM,
    input  [15:0] instruction,
    input         reset,
    input         clock,
    output [15:0] outM,
    output        writeM,
    output [14:0] addressM,
    output [14:0] pc
);

    // Put your code here, hint: a register and pc use !clock
    wire [15:0] alu_out, in_A_reg;

    wire c_mux_0;

    not_n2t not_0(instruction[15], c_mux_0);

    mux_16 mux_16_0(alu_out, instruction, c_mux_0, in_A_reg);

    wire c_reg_A;

    or_n2t or_0(c_mux_0, instruction[5], c_reg_A);

    wire [15:0] out_A_reg;

    register_n2t reg_A(in_A_reg, c_reg_A, ~clock, out_A_reg);

    wire [15:0] in_alu_1, in_alu_2;

    mux_16 mux_16_1(out_A_reg, inM, instruction[12], in_alu_2);

    register_n2t reg_D(alu_out, instruction[15] & instruction[4], clock, in_alu_1);

    wire zr, ng;

    alu alu_0(in_alu_1, in_alu_2, instruction[11], instruction[10], instruction[9], instruction[8], instruction[7], instruction[6], alu_out, zr, ng);

    assign writeM = instruction[3] & instruction[15];

    assign addressM = out_A_reg[14:0];

    assign outM = alu_out;

    wire load = instruction[15] & (instruction[1] & zr | instruction[0] & ~zr & ~ng | instruction[2] & ~zr & ng);

    assign pc = pc_out[14:0];

    wire [15:0] pc_out;

    pc pc_0(out_A_reg, load, ~load, reset, ~clock, pc_out);


endmodule
