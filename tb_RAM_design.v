`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 14:19:15
// Design Name: 
// Module Name: tb_RAM_design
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



module tb_RAM_design;

reg clk;
reg we;
reg [3:0] addr;
reg [7:0] data_in;

wire [7:0] data_out;

// Module instantiation
RAM_design uut (
    .clk(clk),
    .we(we),
    .addr(addr),
    .data_in(data_in),
    .data_out(data_out)
);

// Clock generation
always #5 clk = ~clk;

initial begin

    $dumpfile("ram.vcd");
    $dumpvars(0, tb_RAM_design);

    clk = 0;
    we = 0;
    addr = 0;
    data_in = 0;

    // Write operation
    #10;
    we = 1;
    addr = 4'd0;
    data_in = 8'd25;

    #10;
    addr = 4'd1;
    data_in = 8'd50;

    #10;
    addr = 4'd2;
    data_in = 8'd75;

    // Read operation
    #10;
    we = 0;
    addr = 4'd0;

    #10;
    $display("Address 0 = %d", data_out);

    addr = 4'd1;
    #10;
    $display("Address 1 = %d", data_out);

    addr = 4'd2;
    #10;
    $display("Address 2 = %d", data_out);

    $display("RAM TEST COMPLETED");

    $finish;

end

endmodule

