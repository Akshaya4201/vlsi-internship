`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 21:33:00
// Design Name: 
// Module Name: tb_mux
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

module tb_mux;

reg a, b, sel;
wire y;

reg expected;
integer errors;

mux uut (
    .a(a),
    .b(b),
    .sel(sel),
    .y(y)
);

task check_output;
    input exp;
    begin
        expected = exp;
        #10;

        if (y === expected) begin
            $display("PASS: a=%b b=%b sel=%b y=%b",
                      a, b, sel, y);
        end
        else begin
            $display("FAIL: a=%b b=%b sel=%b expected=%b actual=%b",
                      a, b, sel, expected, y);
            errors = errors + 1;
        end
    end
endtask

initial begin
    errors = 0;

    a=0; b=0; sel=0; check_output(0);
    a=0; b=1; sel=0; check_output(0);
    a=0; b=1; sel=1; check_output(1);
    a=1; b=0; sel=1; check_output(0);
    a=1; b=1; sel=0; check_output(1);

    if (errors == 0)
        $display("ALL TESTS PASSED!");
    else
        $display("TESTS FAILED: %0d errors", errors);

    $finish;
end

endmodule

