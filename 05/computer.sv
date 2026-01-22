`include "./cpu.sv"
`include "rom_32K.sv"
`include "memory.sv"

`define computer 1

module computer(
    input  reset,
    input clock
);

  // Put your code here, hint: memory uses !clock.
  // memory must be named memory, it has integration in the verilator compile script: memory memory(...
  // rom_32K must be named rom, it has integration in the verilator compile script: rom_32K rom(...

  wire [15:0] instruction, outM, inM;
  wire [14:0] addressM, pc;
  wire writeM;
  cpu cpu(inM, instruction, reset, clock, outM, writeM, addressM, pc);
  rom_32K rom(pc, instruction);
  memory memory(outM, ~clock, writeM, addressM, inM);


endmodule