`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/01/2026 05:26:31 PM
// Design Name: 
// Module Name: xor_gate_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module xor_gate_tb;
    logic a, b, y;
    logic [2:0] test;
    
    localparam T = 10;
    xor_gate dut (.a(a), .b(b), .y(y));
    
    initial begin
        for (test = 0; test < 4; test++) begin
            {a,b} = test;
            #T;
            
        end //end for loop test
        
        #T $finish;
    end //end tb
endmodule
