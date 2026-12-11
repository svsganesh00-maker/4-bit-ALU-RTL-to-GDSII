`timescale 1ns/1ps

module alu_4bit_tb;

reg [3:0] A, B;
reg [2:0] S;
wire [3:0] Y;
wire Cout;

reg [3:0] expected;
reg expected_cout;

integer pass_count = 0;
integer fail_count = 0;

alu_4bit uut (
    .A(A),
    .B(B),
    .S(S),
    .Y(Y),
    .Cout(Cout)
);

task check_result;
    input [3:0] exp;
    input exp_cout;
    begin
        expected = exp;
        expected_cout = exp_cout;
        #10;

        if ((Y === expected) &&
            (Cout === expected_cout)) begin
            $display("PASS: S=%b Y=%b Cout=%b",
                     S, Y, Cout);
            pass_count = pass_count + 1;
        end
        else begin
            $display("FAIL: S=%b Expected Y=%b Cout=%b Actual Y=%b Cout=%b",
                     S, expected, expected_cout, Y, Cout);
            fail_count = fail_count + 1;
        end
    end
endtask

initial begin
    $dumpfile("alu_4bit.vcd");
    $dumpvars(0, alu_4bit_tb);

    // Test all six operations
    A = 4'b1010;
    B = 4'b0011;

    S = 3'b000; check_result(4'b1101, 1'b0);
    S = 3'b001; check_result(4'b0111, 1'b0);
    S = 3'b010; check_result(4'b0010, 1'b0);
    S = 3'b011; check_result(4'b1011, 1'b0);
    S = 3'b100; check_result(4'b1001, 1'b0);
    S = 3'b101; check_result(4'b0101, 1'b0);

    // Test addition with carry-out
    A = 4'b1010;
    B = 4'b1010;
    S = 3'b000;
    check_result(4'b0100, 1'b1);

    $display("----------------------");
    $display("Total PASS = %0d", pass_count);
    $display("Total FAIL = %0d", fail_count);
    $display("----------------------");

    $finish;
end

endmodule