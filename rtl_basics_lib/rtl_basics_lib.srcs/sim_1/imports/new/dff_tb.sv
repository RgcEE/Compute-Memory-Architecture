`timescale 1ns / 1ps
/* ==============================================================

File: dff_tb.sv
Author: Rey Gomez
Date: 2026-04-1
Usage: D-Flip-Flop

Summary: 

==================================================================*/


module dff_tb;
  logic clk, d, q;

  dff dut(.clk(clk), .d(d), .q(q));

  // clock: toggle every 5ns = 10ns period
  initial clk = 0;
  always #5 clk = ~clk;

  initial begin
    d=0; #12;   // q stays 0 after first rising edge
    d=1; #10;   // q becomes 1 on next rising edge
    d=0; #10;   // q goes back to 0
    d=1; #10;
    d=1; #10;
    #10 $finish;
  end

  initial $monitor("t=%0t | clk=%b d=%b | q=%b", $time, clk, d, q);
endmodule
