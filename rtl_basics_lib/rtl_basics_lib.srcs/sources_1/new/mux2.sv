`timescale 1ns / 1ps
/* ==============================================================

File: mux2.sv
Author: Rey Gomez
Date: 2026-04-1
Usage: Testing and_gate logic

Summary: 

==================================================================*/


module mux2(
    input logic [3:0] d0,
    input logic [3:0] d1,
    input logic [1:0] sel,
    output logic [3:0] y
    );
    
    assign y = sel ? d1 : d0; // if sel TRUE: y=d1 else y=d0
    
endmodule
