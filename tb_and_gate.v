`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 21:43:01
// Design Name: 
// Module Name: tb_and_gate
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



module tb_and_gate;

reg a, b;
wire y;

and_gate uut (
    .a(a),
    .b(b),
    .y(y)
);

initial begin
    $monitor("A=%b B=%b Y=%b", a, b, y);

    a = 0; b = 0; #10;
    if (y === 0)
        $display("PASS");
    else
        $display("FAIL");

    a = 0; b = 1; #10;
    if (y === 0)
        $display("PASS");
    else
        $display("FAIL");

    a = 1; b = 0; #10;
    if (y === 0)
        $display("PASS");
    else
        $display("FAIL");

    a = 1; b = 1; #10;
    if (y === 1)
        $display("PASS");
    else
        $display("FAIL");

    $display("Testing completed!");
    $finish;
end

endmodule

