`timescale 1ns / 1ps
/* ==============================================================

File: mux2_tb.sv
Author: Rey Gomez
Date: 2026-04-1
Usage: Testing and_gate logic

Summary: 

==================================================================*/


module mux2_tb;

    logic [3:0] d0,d1,y;
    logic sel;
    
    
    // DUT instantiation
    mux2 dut(
        .d0(d0),
        .d1(d1),
        .y(y),
        .sel(sel)    
    );
    
    // Timing 
    localparam T = 10;
    
    // Creating Task: check
    task automatic check(
        input logic [3:0] a,
        input logic [3:0] b,
        input logic s
        );
        
        d0 = a;
        d1 = b;
        sel = s;
        
        #T;    
    endtask    
    
        
    
    
    // Stimulus
    
    initial begin
        $display("=== mux2 Testbench ===");
        check(4'd9, 4'd5, 1'b0);
        #T;
        check(4'd15, 4'd2, 1'b0);
        #T;
        check(4'd3, 4'd7, 1'b0);
        #T;
        
        check(4'd9, 4'd5, 1'b1);
        #T;
        check(4'd15, 4'd2, 1'b1);
        #T;
        check(4'd3, 4'd7, 1'b1);
        
        #T $finish;
        
        
    
    end
    
    
endmodule
