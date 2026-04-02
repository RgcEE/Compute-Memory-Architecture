`timescale 1ns / 1ps
/* ==============================================================

File: and_gate_tb.sv
Author: Rey Gomez
Date: 2026-04-1
Usage: Testing and_gate logic

Summary: 

==================================================================*/


module and_gate_tb;

    logic a, b, y;
    
    localparam T = 10;
    
    and_gate dut (.a(a), .b(b), .y(y));
    
    initial begin
        a=0; b=0; #T;
        a=0; b=1; #T;
        a=1; b=0; #T;
        a=1; b=1; #T;
        
        #T $finish;
    end
    
    initial $monitor("t=%0t | a=%b b=%b | y=%b", $time, a, b, y);

endmodule
        