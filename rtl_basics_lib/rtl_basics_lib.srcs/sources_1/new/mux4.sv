`timescale 1ns / 1ps
/* ==============================================================

File: mux4.sv
Author: Rey Gomez
Date: 2026-04-1
Usage: Testing logic

Summary: 

==================================================================*/


module mux4(
    input logic [3:0] d0,d1,d2,d3,
    input logic [1:0] sel,
    output logic [3:0] y
    );
    
    logic [3:0] low, high;
    
    mux2 h_mux(d0,d1,sel[0], low);
    mux2 l_mux(d2,d3,sel[0], high);
    mux2 finalmux(low, high, sel[1], y);
    
endmodule
