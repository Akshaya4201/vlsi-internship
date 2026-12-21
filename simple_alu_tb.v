`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.12.2026 14:00:31
// Design Name: 
// Module Name: simple_alu_tb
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



module simple_alu_tb;

reg [3:0] a, b;
reg [1:0] sel;
wire [4:0] result;

// DUT Instantiation
simple_alu uut (
    .a(a),
    .b(b),
    .sel(sel),
    .result(result)
);

initial begin
    $monitor("a=%d b=%d sel=%b result=%d",
              a, b, sel, result);

    // Addition
    a = 4'd5; b = 4'd3; sel = 2'b00;
    #10;

    // Subtraction
    a = 4'd7; b = 4'd2; sel = 2'b01;
    #10;

    // AND
    a = 4'd6; b = 4'd3; sel = 2'b10;
    #10;

    // OR
    a = 4'd4; b = 4'd2; sel = 2'b11;
    #10;

    $finish;
end

endmodule

