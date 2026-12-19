`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.12.2026 18:37:21
// Design Name: 
// Module Name: tb_Combinational_circuits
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



module tb_Combinational_circuits;

reg a;
reg b;

wire and_y;
wire or_y;
wire not_y;
wire nand_y;
wire nor_y;
wire xor_y;
wire xnor_y;

// Instantiate design module
Combinational_circuits uut (
    .a(a),
    .b(b),
    .and_y(and_y),
    .or_y(or_y),
    .not_y(not_y),
    .nand_y(nand_y),
    .nor_y(nor_y),
    .xor_y(xor_y),
    .xnor_y(xnor_y)
);

initial begin

    $dumpfile("combinational_circuits.vcd");
    $dumpvars(0, tb_Combinational_circuits);

    $monitor("Time=%0t | a=%b b=%b | AND=%b OR=%b NOT=%b NAND=%b NOR=%b XOR=%b XNOR=%b",
    $time, a, b, and_y, or_y, not_y,
    nand_y, nor_y, xor_y, xnor_y);

    a = 0; b = 0;
    #10;

    a = 0; b = 1;
    #10;

    a = 1; b = 0;
    #10;

    a = 1; b = 1;
    #10;


end

endmodule

