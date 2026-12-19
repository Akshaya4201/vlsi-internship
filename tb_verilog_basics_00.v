`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.12.2026 17:08:12
// Design Name: 
// Module Name: tb_verilog_basics_00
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

module tb_verilog_basics_00;

reg a;
reg b;
wire y;

// Instantiate the design
verilog_basics_00 uut (
    .a(a),
    .b(b),
    .y(y)
);

// Apply input combinations
initial begin

    $monitor("Time=%0t | a=%b | b=%b | y=%b", $time, a, b, y);

    a = 0; b = 0;
    #10;

    a = 0; b = 1;
    #10;

    a = 1; b = 0;
    #10;

    a = 1; b = 1;
    #10;

    $finish;
end

endmodule
