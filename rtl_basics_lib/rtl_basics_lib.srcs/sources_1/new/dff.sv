/* ==============================================================

File: dff.sv
Author: Rey Gomez
Date: 2026-04-1
Usage: D-Flip-Flop

Summary: 

==================================================================*/

module dff(
  input  logic clk,
  input  logic d,
  output logic q
);
  always_ff @(posedge clk)
    q <= d;
endmodule