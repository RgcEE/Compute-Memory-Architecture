`timescale 1ns / 1ps
/* ==============================================================

File: nand_gate_tb.sv
Author: Rey Gomez
Date: 2026-04-1
Usage: Testing and_gate logic

Summary: 

==================================================================*/


module nand_gate_tb;

    logic a, b, y;
    logic [2:0] test;
    
    localparam T = 10;
    nand_gate dut (.a(a), .b(b), .y(y));
    
    initial begin
        for (test = 0; test < 4; test++) begin
            {a,b} = test;
            #T;
            
        end //end for loop test
        
        #T $finish;
    end //end tb
    
endmodule