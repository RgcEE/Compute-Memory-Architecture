/* ==============================================================

File: and_gate.sv
Author: Rey Gomez
Date: 2026-04-1
Usage: 

Summary: 

==================================================================*/

module and_gate(
    input logic a,
    input logic b,
    output logic y
    );
    
    assign y = a & b;
endmodule