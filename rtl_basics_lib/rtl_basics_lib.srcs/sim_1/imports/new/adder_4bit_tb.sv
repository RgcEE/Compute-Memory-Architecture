/* ==============================================================

File: adder_4bit_tb.sv
Author: Rey Gomez
Date: 2026-04-1
Usage: 

Summary: 

==================================================================*/

module adder_4bit_tb;
  logic [3:0] a, b;
  logic [4:0] sum;

  adder_4bit dut(.a(a), .b(b), .sum(sum));

  initial begin
    a=4'b0011; b=4'b0101; #10;  // 3+5 = 8
    a=4'b1111; b=4'b0001; #10;  // 15+1 = 16, carry!
    a=4'b1010; b=4'b0110; #10;  // 10+6 = 16, carry!
    a=4'b0000; b=4'b0000; #10;
    #10 $finish;
  end

  initial $monitor("a=%d b=%d | sum=%d (binary: %b)", a, b, sum, sum);
endmodule
