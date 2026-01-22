`ifndef mux_16
  `include "../01/mux_16.sv"
`endif
`include "../03/ram_16K_optimized.sv"
`include "screen_8K.sv"
`include "dmux.sv"


module memory(input[15:0] in, input clock, load, input[14:0] address, output[15:0] out);
  reg [15:0] scancode /*verilator public*/;

    // Put your code here
    wire is_keyboard = address[14] & address[13];

    wire [15:0] out_ram;
    wire load_ram;
    ram_16K_optimized ram16k(in, address[13:0], load_ram, clock, out_ram);

    wire [15:0] out_screen;
    wire load_screen;
    screen_8K screen(in, address[12:0], load_screen & ~is_keyboard, clock, out_screen);

    dmux dmux_0(load, address[14], load_ram, load_screen);

    wire [15:0] out_mux_0;

    mux_16 mux_16_0(out_ram, out_screen, address[14], out_mux_0);
    
    mux_16 mux_16_1(out_mux_0, scancode, is_keyboard, out);



endmodule