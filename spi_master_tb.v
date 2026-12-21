`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.12.2026 15:22:38
// Design Name: 
// Module Name: spi_master_tb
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



`timescale 1ns/1ps

module spi_master_tb;

reg clk, rst, start, miso;
reg [7:0] tx_data;

wire mosi, sclk, cs_n, busy, done;
wire [7:0] rx_data;

reg [7:0] expected_rx;
integer i;

spi_master #(.CLK_DIV(2)) DUT (
    .clk(clk),
    .rst(rst),
    .start(start),
    .tx_data(tx_data),
    .miso(miso),
    .mosi(mosi),
    .sclk(sclk),
    .cs_n(cs_n),
    .rx_data(rx_data),
    .busy(busy),
    .done(done)
);

// Clock generation
always #5 clk = ~clk;

initial begin
    clk = 0;
    rst = 1;
    start = 0;
    miso = 0;

    tx_data = 8'b11001010;
    expected_rx = 8'b10110101;

    // Reset
    #20;
    rst = 0;

    #20;
    start = 1;

    @(posedge clk);
    #1 start = 0;

    // Send receive data MSB first.
    for (i = 7; i >= 0; i = i - 1) begin
        wait(sclk == 0);
        @(negedge clk);
        miso = expected_rx[i];

        wait(sclk == 1);
        @(negedge clk);
    end

    wait(done == 1);
    #1;

    $display("-------------------------");
    $display("SPI MASTER TEST");
    $display("TX DATA : %b", tx_data);
    $display("RX DATA : %b", rx_data);
    $display("EXPECTED: %b", expected_rx);

    if (rx_data == expected_rx)
        $display("TEST PASSED");
    else
        $display("TEST FAILED");

    $display("-------------------------");

    #20;
    $finish;
end

endmodule
