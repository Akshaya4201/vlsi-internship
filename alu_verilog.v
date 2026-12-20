`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 13:06:15
// Design Name: 
// Module Name: alu_verilog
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



module alu_verilog(
    input [7:0] a,
    input [7:0] b,
    input [2:0] sel,
    output reg [7:0] result,
    output reg zero
);

always @(*) begin
    case (sel)

        3'b000: result = a + b;   // Addition
        3'b001: result = a - b;   // Subtraction
        3'b010: result = a & b;   // AND
        3'b011: result = a | b;   // OR
        3'b100: result = a ^ b;   // XOR
        3'b101: result = ~a;      // NOT
        3'b110: result = a << 1;  // Left shift
        3'b111: result = a >> 1;  // Right shift

        default: result = 8'b00000000;

    endcase

    zero = (result == 8'b00000000);
end

endmodule


