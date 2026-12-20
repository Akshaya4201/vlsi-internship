`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 11:43:19
// Design Name: 
// Module Name: Mealy_FSM_Verilog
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

module mealy_fsm(
    input clk,
    input reset,
    input in,
    output reg out
);

reg [1:0] state;

parameter S0 = 2'b00,
          S1 = 2'b01,
          S2 = 2'b10;

always @(posedge clk) begin
    if (reset)
        state <= S0;
    else begin
        case (state)

            S0: begin
                if (in)
                    state <= S1;
                else
                    state <= S0;
            end

            S1: begin
                if (in)
                    state <= S1;
                else
                    state <= S2;
            end

            S2: begin
                if (in)
                    state <= S1;
                else
                    state <= S0;
            end

            default: state <= S0;

        endcase
    end
end

always @(*) begin
    if (state == S2 && in == 1'b1)
        out = 1'b1;
    else
        out = 1'b0;
end

endmodule

