/* Automatically generated from https://wokwi.com/projects/479633362230032385 */

`default_nettype none

// verilator lint_off UNUSEDSIGNAL
// verilator lint_off PINCONNECTEMPTY

module tt_um_wokwi_479633362230032385(
  input  wire [7:0] ui_in,    // Dedicated inputs
  output wire [7:0] uo_out,    // Dedicated outputs
  input  wire [7:0] uio_in,    // IOs: Input path
  output wire [7:0] uio_out,    // IOs: Output path
  output wire [7:0] uio_oe,    // IOs: Enable path (active high: 0=input, 1=output)
  input ena,
  input clk,
  input rst_n
);
  wire net1 = clk;
  wire net2 = ui_in[2];
  wire net3 = ui_in[3];
  wire net4 = ui_in[4];
  wire net5 = ui_in[5];
  wire net6;
  wire net7;
  wire net8;
  wire net9 = 1'b0;
  wire net10 = 1'b1;
  wire net11 = 1'b1;
  wire net12 = 1'b0;
  wire net13 = 1'b1;
  wire net14;
  wire net15;
  wire net16;
  wire net17;
  wire net18;
  wire net19;
  wire net20;
  wire net21;
  wire net22;
  wire net23;
  wire net24;
  wire net25;
  wire net26;
  wire net27;
  wire net28;
  wire net29;
  wire net30;
  wire net31;
  wire net32;
  wire net33;
  wire net34;
  wire net35;
  wire net36;
  wire net37;
  wire net38;
  wire net39;
  wire net40;
  wire net41;
  wire net42;
  wire net43;
  wire net44;
  wire net45;
  wire net46;
  wire net47;
  wire net48;
  wire net49;
  wire net50;
  wire net51;
  wire net52;
  wire net53;
  wire net54;
  wire net55;
  wire net56;
  wire net57;
  wire net58;
  wire net59;
  wire net60;

  assign uo_out[0] = net1;
  assign uo_out[1] = net6;
  assign uo_out[2] = net7;
  assign uo_out[3] = net8;
  assign uo_out[4] = 0;
  assign uo_out[5] = 0;
  assign uo_out[6] = 0;
  assign uo_out[7] = 0;
  assign uio_out[0] = 0;
  assign uio_oe[0] = 0;
  assign uio_out[1] = 0;
  assign uio_oe[1] = 0;
  assign uio_out[2] = 0;
  assign uio_oe[2] = 0;
  assign uio_out[3] = 0;
  assign uio_oe[3] = 0;
  assign uio_out[4] = 0;
  assign uio_oe[4] = 0;
  assign uio_out[5] = 0;
  assign uio_oe[5] = 0;
  assign uio_out[6] = 0;
  assign uio_oe[6] = 0;
  assign uio_out[7] = 0;
  assign uio_oe[7] = 0;

  not_cell not1 (
    .in (net1),
    .out (net14)
  );
  not_cell not2 (
    .in (net14),
    .out (net6)
  );
  not_cell not3 (
    .in (net6),
    .out (net15)
  );
  not_cell not4 (
    .in (net15),
    .out (net16)
  );
  xor_cell xor1 (
    .a (net6),
    .b (net8),
    .out (net7)
  );
  not_cell not5 (
    .in (net16),
    .out (net17)
  );
  not_cell not6 (
    .in (net17),
    .out (net18)
  );
  not_cell not7 (
    .in (net18),
    .out (net19)
  );
  not_cell not8 (
    .in (net19),
    .out (net20)
  );
  not_cell not9 (
    .in (net20),
    .out (net21)
  );
  not_cell not10 (
    .in (net21),
    .out (net22)
  );
  not_cell not11 (
    .in (net22),
    .out (net23)
  );
  not_cell not12 (
    .in (net23),
    .out (net24)
  );
  not_cell not13 (
    .in (net24),
    .out (net25)
  );
  not_cell not14 (
    .in (net25),
    .out (net26)
  );
  not_cell not15 (
    .in (net26),
    .out (net27)
  );
  not_cell not16 (
    .in (net27),
    .out (net28)
  );
  mux_cell mux1 (
    .a (net16),
    .b (net18),
    .sel (net2),
    .out (net29)
  );
  mux_cell mux2 (
    .a (net20),
    .b (net22),
    .sel (net2),
    .out (net30)
  );
  mux_cell mux3 (
    .a (net29),
    .b (net30),
    .sel (net3),
    .out (net31)
  );
  mux_cell mux4 (
    .a (net32),
    .b (net33),
    .sel (net3),
    .out (net34)
  );
  mux_cell mux5 (
    .a (net24),
    .b (net26),
    .sel (net2),
    .out (net32)
  );
  mux_cell mux6 (
    .a (net28),
    .b (net35),
    .sel (net2),
    .out (net33)
  );
  mux_cell mux7 (
    .a (net31),
    .b (net34),
    .sel (net4),
    .out (net36)
  );
  not_cell not17 (
    .in (net28),
    .out (net37)
  );
  not_cell not18 (
    .in (net37),
    .out (net35)
  );
  not_cell not19 (
    .in (net35),
    .out (net38)
  );
  not_cell not20 (
    .in (net38),
    .out (net39)
  );
  not_cell not21 (
    .in (net39),
    .out (net40)
  );
  not_cell not22 (
    .in (net40),
    .out (net41)
  );
  not_cell not23 (
    .in (net41),
    .out (net42)
  );
  not_cell not24 (
    .in (net42),
    .out (net43)
  );
  not_cell not25 (
    .in (net43),
    .out (net44)
  );
  not_cell not26 (
    .in (net44),
    .out (net45)
  );
  not_cell not27 (
    .in (net45),
    .out (net46)
  );
  not_cell not28 (
    .in (net46),
    .out (net47)
  );
  not_cell not29 (
    .in (net47),
    .out (net48)
  );
  not_cell not30 (
    .in (net48),
    .out (net49)
  );
  not_cell not31 (
    .in (net49),
    .out (net50)
  );
  not_cell not32 (
    .in (net50),
    .out (net51)
  );
  mux_cell mux8 (
    .a (net39),
    .b (net41),
    .sel (net2),
    .out (net52)
  );
  mux_cell mux9 (
    .a (net43),
    .b (net45),
    .sel (net2),
    .out (net53)
  );
  mux_cell mux10 (
    .a (net52),
    .b (net53),
    .sel (net3),
    .out (net54)
  );
  mux_cell mux11 (
    .a (net55),
    .b (net56),
    .sel (net3),
    .out (net57)
  );
  mux_cell mux12 (
    .a (net47),
    .b (net49),
    .sel (net2),
    .out (net55)
  );
  mux_cell mux13 (
    .a (net51),
    .b (net58),
    .sel (net2),
    .out (net56)
  );
  mux_cell mux14 (
    .a (net54),
    .b (net57),
    .sel (net4),
    .out (net59)
  );
  not_cell not33 (
    .in (net51),
    .out (net60)
  );
  not_cell not34 (
    .in (net60),
    .out (net58)
  );
  mux_cell mux15 (
    .a (net36),
    .b (net59),
    .sel (net5),
    .out (net8)
  );
endmodule
