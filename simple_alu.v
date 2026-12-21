`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.12.2026 13:56:33
// Design Name: 
// Module Name: simple_alu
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



module simple_alu(
    input [3:0] a,
    input [3:0] b,
    input [1:0] sel,
    output reg [4:0] result
);

always @(*) begin
    case(sel)
        2'b00: result = a + b;  // Addition
        2'b01: result = a - b;  // Subtraction
        2'b10: result = a & b;  // AND
        2'b11: result = a | b;  // OR
    endcase
end

endmodule
