`timescale 1ns / 1ps
/* ==============================================================

File: xnor_gate.sv
Author: Rey Gomez
Date: 2026-04-1
Usage: Testing and_gate logic

Summary: 

==================================================================*/


module xnor_gate(
    input logic a,
    input logic b,
    output logic y
    );
    
    assign y = ~(a ^ b);

endmodule
