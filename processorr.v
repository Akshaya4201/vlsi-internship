`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 23:28:34
// Design Name: 
// Module Name: processorr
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
    input wire rst,
    output reg [7:0] result
);

reg [7:0] registers [0:7];

reg [31:0] instructions [0:3];

reg [31:0] if_id;
reg [31:0] id_ex;
reg [31:0] ex_mem;
reg [31:0] mem_wb;

reg [7:0] ex_result;
reg [2:0] ex_rd;

integer i;

initial begin
    instructions[0] = {4'd0, 3'd1, 3'd2, 3'd3, 19'd0};
    instructions[1] = {4'd1, 3'd1, 3'd2, 3'd4, 19'd0};
    instructions[2] = {4'd2, 3'd1, 3'd2, 3'd5, 19'd0};
    instructions[3] = {4'd3, 3'd1, 3'd2, 3'd6, 19'd0};
end

reg [31:0] pc;
reg [7:0] a, b;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        pc <= 0;
        if_id <= 0;
        id_ex <= 0;
        ex_mem <= 0;
        mem_wb <= 0;
        result <= 0;

        for (i = 0; i < 8; i = i + 1)
            registers[i] <= 0;

        registers[1] <= 8'd10;
        registers[2] <= 8'd5;
    end
    else begin
        // Write Back
        if (mem_wb[31:28] != 4'hF)
            registers[mem_wb[21:19]] <= mem_wb[7:0];

        // Memory stage: pass result
        mem_wb <= ex_mem;

        // Execute stage
        ex_result = 0;
        ex_rd = id_ex[21:19];

        a = registers[id_ex[27:25]];
        b = registers[id_ex[24:22]];

        case (id_ex[31:28])
            0: ex_result = a + b;
            1: ex_result = a - b;
            2: ex_result = a & b;
            3: ex_result = a | b;
            default: ex_result = 0;
        endcase

        ex_mem <= {id_ex[31:22], ex_rd, 11'd0, ex_result};

        // Decode stage
        id_ex <= if_id;

        // Fetch stage
        if (pc < 16) begin
            if_id <= instructions[pc[3:2]];
            pc <= pc + 4;
        end
        else begin
            if_id <= {4'hF, 28'd0};
        end

        result <= registers[6];
    end
end

endmodule

