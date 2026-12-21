`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.12.2026 15:17:53
// Design Name: 
// Module Name: spi_master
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

module spi_master #(
    parameter CLK_DIV = 4
)(
    input wire clk,
    input wire rst,
    input wire start,
    input wire [7:0] tx_data,
    input wire miso,

    output reg mosi,
    output reg sclk,
    output reg cs_n,
    output reg [7:0] rx_data,
    output reg busy,
    output reg done
);

reg [7:0] tx_shift;
reg [7:0] rx_shift;
reg [3:0] bit_count;
reg [15:0] clk_count;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        mosi <= 0;
        sclk <= 0;
        cs_n <= 1;
        rx_data <= 0;
        tx_shift <= 0;
        rx_shift <= 0;
        bit_count <= 0;
        clk_count <= 0;
        busy <= 0;
        done <= 0;
    end

    else begin
        done <= 0;

        if (start && !busy) begin
            tx_shift <= tx_data;
            rx_shift <= 0;
            bit_count <= 0;
            clk_count <= 0;
            cs_n <= 0;
            busy <= 1;
            sclk <= 0;
        end

        else if (busy) begin

            if (clk_count == CLK_DIV-1) begin
                clk_count <= 0;

                if (sclk == 0) begin
                    sclk <= 1;
                    rx_shift <= {rx_shift[6:0], miso};
                end

                else begin
                    sclk <= 0;

                    if (bit_count == 7) begin
                        rx_data <= rx_shift;
                        busy <= 0;
                        done <= 1;
                        cs_n <= 1;
                    end

                    else begin
                        bit_count <= bit_count + 1;
                        tx_shift <= {tx_shift[6:0], 1'b0};
                    end
                end
            end

            else begin
                clk_count <= clk_count + 1;
            end
        end
    end
end

always @(*) begin
    mosi = tx_shift[7];
end

endmodule
