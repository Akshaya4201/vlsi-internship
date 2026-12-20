`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 11:44:26
// Design Name: 
// Module Name: fsm_tb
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





`timescale 1ns / 1ps

module fsm_tb;

reg clk;
reg reset;
reg in;

wire moore_out;
wire mealy_out;

moore_fsm M1 (
    .clk(clk),
    .reset(reset),
    .in(in),
    .out(moore_out)
);

mealy_fsm M2 (
    .clk(clk),
    .reset(reset),
    .in(in),
    .out(mealy_out)
);

always #5 clk = ~clk;

initial begin
    clk = 0;
    reset = 1;
    in = 0;

    #10 reset = 0;

    #10 in = 1;
    #10 in = 0;
    #10 in = 1;
    #10 in = 0;
    #10 in = 1;

    #10 in = 0;

    #20 $finish;
end

initial begin
    $monitor("Time=%0t Input=%b Moore=%b Mealy=%b",
             $time, in, moore_out, mealy_out);
end

endmodule



