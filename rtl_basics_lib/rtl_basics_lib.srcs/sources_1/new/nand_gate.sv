`timescale 1ns / 1ps
/* ==============================================================

File: nand_gate.sv
Author: Rey Gomez
Date: 2026-04-1
Usage: 

Summary: 

==================================================================*/


module nand_gate(
    input logic a,
    input logic b,
    output logic y
    );
    
    assign y = ~(a & b);

endmodule
