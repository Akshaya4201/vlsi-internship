`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 13:09:27
// Design Name: 
// Module Name: tb_alu_verilog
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


module tb_alu_verilog;

reg [7:0] a;
reg [7:0] b;
reg [2:0] sel;

wire [7:0] result;
wire zero;

// Instantiate ALU
alu_verilog uut (
    .a(a),
    .b(b),
    .sel(sel),
    .result(result),
    .zero(zero)
);

initial begin

    $dumpfile("alu.vcd");
    $dumpvars(0, tb_alu_verilog);

    a = 8'd20;
    b = 8'd10;

    sel = 3'b000;
    #10;
    $display("Addition: %d", result);

    sel = 3'b001;
    #10;
    $display("Subtraction: %d", result);

    sel = 3'b010;
    #10;
    $display("AND: %b", result);

    sel = 3'b011;
    #10;
    $display("OR: %b", result);

    sel = 3'b100;
    #10;
    $display("XOR: %b", result);

    sel = 3'b101;
    #10;
    $display("NOT: %b", result);

    sel = 3'b110;
    #10;
    $display("Left Shift: %b", result);

    sel = 3'b111;
    #10;
    $display("Right Shift: %b", result);

    // Zero flag test
    a = 8'd10;
    b = 8'd10;
    sel = 3'b001;
    #10;
    $display("Zero Flag: %b", zero);

    $finish;

end

endmodule
