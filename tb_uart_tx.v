`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 20:57:48
// Design Name: 
// Module Name: tb_uart_tx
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



module tb_uart_tx;

reg clk;
reg rst;
reg tx_start;
reg [7:0] tx_data;

wire tx;
wire tx_busy;

// Module instantiation
uart_tx #(
    .CLKS_PER_BIT(16)
) uut (
    .clk(clk),
    .rst(rst),
    .tx_start(tx_start),
    .tx_data(tx_data),
    .tx(tx),
    .tx_busy(tx_busy)
);

// Clock generation
always #5 clk = ~clk;

initial begin

    $dumpfile("uart_tx.vcd");
    $dumpvars(0, tb_uart_tx);

    clk = 0;
    rst = 1;
    tx_start = 0;
    tx_data = 0;

    // Reset
    #20;
    rst = 0;

    // Send data A5
    #20;
    tx_data = 8'hA5;
    tx_start = 1;

    #10;
    tx_start = 0;

    // Wait for transmission to start and finish
    wait(tx_busy == 1);
    wait(tx_busy == 0);

    #20;

    $display("UART Transmission Completed");
    $display("Transmitted Data = %h", tx_data);
    $display("TX Line = %b", tx);

    $finish;

end

endmodule
