`timescale 1ns / 1ps
/* ==============================================================

File: mux4_tb.sv
Author: Rey Gomez
Date: 2026-04-08
Usage: Testing mux4 logic

Summary: Testbench for the 4-to-1 mux (4-bit wide).
         Exercises all 4 select combinations across multiple
         data input sets.

==================================================================*/


module mux4_tb;

    logic [3:0] d0, d1, d2, d3, y;
    logic [1:0] sel;

    // DUT instantiation
    mux4 dut(
        .d0(d0),
        .d1(d1),
        .d2(d2),
        .d3(d3),
        .sel(sel),
        .y(y)
    );

    // Timing
    localparam T = 10;

    // Task: apply inputs and wait
    task automatic check(
        input logic [3:0] a, b, c, d,
        input logic [1:0] s
        );

        d0  = a;
        d1  = b;
        d2  = c;
        d3  = d;
        sel = s;

        #T;
    endtask

    // Stimulus
    initial begin
        $display("=== mux4 Testbench ===");
        $display("sel | d0   d1   d2   d3  | y");
        $display("----+--------------------+----");

        // sel=00 -> y should be d0
        check(4'd1,  4'd2,  4'd3,  4'd4,  2'b00); $display(" %b  | %0d    %0d    %0d    %0d   | %0d", sel, d0, d1, d2, d3, y);
        check(4'd9,  4'd5,  4'd7,  4'd3,  2'b00); $display(" %b  | %0d    %0d    %0d    %0d   | %0d", sel, d0, d1, d2, d3, y);

        // sel=01 -> y should be d1
        check(4'd1,  4'd2,  4'd3,  4'd4,  2'b01); $display(" %b  | %0d    %0d    %0d    %0d   | %0d", sel, d0, d1, d2, d3, y);
        check(4'd9,  4'd5,  4'd7,  4'd3,  2'b01); $display(" %b  | %0d    %0d    %0d    %0d   | %0d", sel, d0, d1, d2, d3, y);

        // sel=10 -> y should be d2
        check(4'd1,  4'd2,  4'd3,  4'd4,  2'b10); $display(" %b  | %0d    %0d    %0d    %0d   | %0d", sel, d0, d1, d2, d3, y);
        check(4'd9,  4'd5,  4'd7,  4'd3,  2'b10); $display(" %b  | %0d    %0d    %0d    %0d   | %0d", sel, d0, d1, d2, d3, y);

        // sel=11 -> y should be d3
        check(4'd1,  4'd2,  4'd3,  4'd4,  2'b11); $display(" %b  | %0d    %0d    %0d    %0d   | %0d", sel, d0, d1, d2, d3, y);
        check(4'd9,  4'd5,  4'd7,  4'd3,  2'b11); $display(" %b  | %0d    %0d    %0d    %0d   | %0d", sel, d0, d1, d2, d3, y);

        #T $finish;
    end

endmodule
