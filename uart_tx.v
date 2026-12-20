`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 20:52:16
// Design Name: 
// Module Name: uart_tx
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



module uart_tx #(
    parameter CLKS_PER_BIT = 16
)(
    input clk,
    input rst,
    input tx_start,
    input [7:0] tx_data,
    output reg tx,
    output reg tx_busy
);

reg [7:0] data_reg;
reg [3:0] bit_count;
reg [15:0] clk_count;
reg [2:0] state;

localparam IDLE  = 3'd0,
           START = 3'd1,
           DATA  = 3'd2,
           STOP  = 3'd3;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        tx <= 1'b1;
        tx_busy <= 1'b0;
        data_reg <= 0;
        bit_count <= 0;
        clk_count <= 0;
        state <= IDLE;
    end
    else begin
        case (state)

            IDLE: begin
                tx <= 1'b1;
                tx_busy <= 1'b0;
                if (tx_start) begin
                    data_reg <= tx_data;
                    tx_busy <= 1'b1;
                    clk_count <= 0;
                    state <= START;
                end
            end

            START: begin
                tx <= 1'b0;
                if (clk_count == CLKS_PER_BIT-1) begin
                    clk_count <= 0;
                    bit_count <= 0;
                    state <= DATA;
                end
                else
                    clk_count <= clk_count + 1;
            end

            DATA: begin
                tx <= data_reg[bit_count];
                if (clk_count == CLKS_PER_BIT-1) begin
                    clk_count <= 0;
                    if (bit_count == 7)
                        state <= STOP;
                    else
                        bit_count <= bit_count + 1;
                end
                else
                    clk_count <= clk_count + 1;
            end

            STOP: begin
                tx <= 1'b1;
                if (clk_count == CLKS_PER_BIT-1) begin
                    clk_count <= 0;
                    tx_busy <= 1'b0;
                    state <= IDLE;
                end
                else
                    clk_count <= clk_count + 1;
            end

            default: state <= IDLE;

        endcase
    end
end

endmodule
