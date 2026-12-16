// Half Adder - Testbench
`timescale 1ns / 1ps

module half_adder_tb;

    // Inputs
    reg a;
    reg b;

    // Outputs
    wire sum;
    wire carry;

    // Instantiate the Unit Under Test
    half_adder uut (
        .a(a),
        .b(b),
        .sum(sum),
        .carry(carry)
    );

    initial begin
        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $finish;
    end

endmodule


// Expected truth table
// A  B  | SUM  CARRY
// 0  0  |  0     0
// 0  1  |  1     0
// 1  0  |  1     0
// 1  1  |  0     1
