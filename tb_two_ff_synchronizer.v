`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 21:15:03
// Design Name: 
// Module Name: tb_two_ff_synchronizer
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

module tb_two_ff_synchronizer;

    reg clk;
    reg rst;
    reg async_in;

    wire sync_out;

    two_ff_synchronizer uut (
        .clk(clk),
        .rst(rst),
        .async_in(async_in),
        .sync_out(sync_out)
    );

    // Generate clock
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        async_in = 0;

        // Reset
        #12;
        rst = 0;

        // Change asynchronous input
        #7  async_in = 1;
        #20 async_in = 0;
        #13 async_in = 1;
        #30 async_in = 0;

        #30;
        $finish;
    end

    initial begin
        $monitor("Time=%0t rst=%b async_in=%b sync_out=%b",
                 $time, rst, async_in, sync_out);
    end

endmodule

