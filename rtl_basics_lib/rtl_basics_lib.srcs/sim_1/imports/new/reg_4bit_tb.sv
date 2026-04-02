`timescale 1ns / 1ps
/* ==============================================================

File: dff.sv
Author: Rey Gomez
Date: 2026-04-1
Usage: D-Flip-Flop

Summary: 

==================================================================*/


module reg_4bit_tb;
  logic       clk, reset;
  logic [3:0] d, q;

  reg_4bit dut(.clk(clk), .reset(reset), .d(d), .q(q));

  initial clk = 0;
  always #5 clk = ~clk;

  initial begin
    reset=1; d=4'b1010; #20;  // reset holds q at 0 no matter what d is
    reset=0; d=4'b1010; #10;  // now q loads 1010
    d=4'b0011; #10;            // q becomes 0011
    d=4'b1111; #10;
    reset=1; #10;              // reset again, q goes back to 0
    #10 $finish;
  end

  initial $monitor("t=%0t | reset=%b d=%b | q=%b", $time, reset, d, q);
endmodule
