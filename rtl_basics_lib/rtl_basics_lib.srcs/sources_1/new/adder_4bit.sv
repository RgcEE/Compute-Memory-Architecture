/* ==============================================================

File: adder_4bit.sv
Author: Rey Gomez
Date: 2026-04-1
Usage: 

Summary: 

==================================================================*/

module adder_4bit(
  input  logic [3:0] a,
  input  logic [3:0] b,
  output logic [4:0] sum
);
  assign sum = a + b;
endmodule