`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.12.2026 16:24:12
// Design Name: 
// Module Name: tb_flippy_bits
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


module tb_flippy_bits;

  logic clk;
  logic resetn;
  logic bit_out;

  flippy_bits dut (
    .clk    (clk),
    .resetn (resetn),
    .bit_out(bit_out)
  );

  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  initial begin
    resetn = 0;
    #20;
    resetn = 1;
    #1000;
    $finish;
  end

endmodule
