
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.12.2026 16:13:15
// Design Name: 
// Module Name: flippy_bits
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


module flippy_bits(
input logic clk,
input logic resetn,
output logic bit_out
    );

logic [4:0] counter;
    
always_ff @(posedge clk or negedge resetn)begin
        if(!resetn)begin
          counter <= 5'd0;
          bit_out <= 1'b0;
        end else begin
          counter <= counter + 1;
          bit_out <= ^counter;
        end
end
endmodule
