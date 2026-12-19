`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.12.2026 18:34:06
// Design Name: 
// Module Name: Combinational_circuits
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


module Combinational_circuits(
    input a,
    input b,
    output and_y,
    output or_y,
    output not_y,
    output nand_y,
    output nor_y,
    output xor_y,
    output xnor_y
    );

assign and_y  = a & b;
assign or_y   = a | b;
assign not_y  = ~a;
assign nand_y = ~(a & b);
assign nor_y  = ~(a | b);
assign xor_y  = a ^ b;
assign xnor_y = ~(a ^ b);

endmodule
