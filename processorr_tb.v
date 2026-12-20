`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 23:29:54
// Design Name: 
// Module Name: processorr_tb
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
wire [7:0] result;

processor uut(
    .clk(clk),
    .rst(rst),
    .result(result)
);

always #5 clk = ~clk;

initial begin
    clk = 0;
    rst = 1;

    #10;
    rst = 0;

    #150;

    $display("ADD result = %d", uut.registers[3]);
    $display("SUB result = %d", uut.registers[4]);
    $display("AND result = %d", uut.registers[5]);
    $display("OR result  = %d", uut.registers[6]);

    if (uut.registers[3] == 15 &&
        uut.registers[4] == 5 &&
        uut.registers[5] == 0 &&
        uut.registers[6] == 15)
        $display("TEST PASSED");
    else
        $display("TEST FAILED");

    $finish;
end

initial begin
    $monitor("Time=%0t | PC=%d | Result=%d",
             $time, uut.pc, result);
end

endmodule

