`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 23:09:10
// Design Name: 
// Module Name: processor_tb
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


module processor_tb;

reg clk;
reg rst;

processor uut (
    .clk(clk),
    .rst(rst)
);

// Clock generation
always #5 clk = ~clk;

// Test sequence
initial begin
    clk = 0;
    rst = 1;

    #10;
    rst = 0;

    #100;

    $display("Processor simulation completed");
    $finish;
end

// Monitor signals
initial begin
    $monitor("Time=%0t | PC=%d | IF_ID=%h | ID_EX=%h | EX_MEM=%h | MEM_WB=%h",
             $time, uut.pc, uut.IF_ID, uut.ID_EX,
             uut.EX_MEM, uut.MEM_WB);
end

endmodule
