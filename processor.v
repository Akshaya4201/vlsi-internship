`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 23:08:02
// Design Name: 
// Module Name: processor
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

module processor(
    input wire clk,
    input wire rst
);

reg [7:0] registers [0:7];
reg [31:0] instructions [0:3];
reg [31:0] pc;

// Pipeline registers
reg [31:0] IF_ID;
reg [31:0] ID_EX;
reg [31:0] EX_MEM;
reg [31:0] MEM_WB;

reg [7:0] alu_result;
reg [2:0] rd;

initial begin
    instructions[0] = {4'd0, 3'd1, 3'd2, 3'd3, 18'd0}; // ADD
    instructions[1] = {4'd1, 3'd1, 3'd2, 3'd4, 18'd0}; // SUB
    instructions[2] = {4'd2, 3'd1, 3'd2, 3'd5, 18'd0}; // AND
    instructions[3] = {4'd3, 3'd1, 3'd2, 3'd6, 18'd0}; // OR
end

integer i;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        pc <= 0;
        IF_ID <= 0;
        ID_EX <= 0;
        EX_MEM <= 0;
        MEM_WB <= 0;
        for (i = 0; i < 8; i = i + 1)
            registers[i] <= 0;
    end
    else begin
        IF_ID <= instructions[pc[3:2]];
        pc <= pc + 4;

        ID_EX <= IF_ID;
        EX_MEM <= ID_EX;
        MEM_WB <= EX_MEM;

        if (IF_ID != 0) begin
            rd = IF_ID[21:19];
            case (IF_ID[31:28])
                0: alu_result = registers[IF_ID[27:25]] +
                                registers[IF_ID[24:22]];
                1: alu_result = registers[IF_ID[27:25]] -
                                registers[IF_ID[24:22]];
                2: alu_result = registers[IF_ID[27:25]] &
                                registers[IF_ID[24:22]];
                3: alu_result = registers[IF_ID[27:25]] |
                                registers[IF_ID[24:22]];
            endcase
            if (rd != 0)
                registers[rd] <= alu_result;
        end
    end
end

endmodule
