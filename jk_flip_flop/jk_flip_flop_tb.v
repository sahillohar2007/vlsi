// JK Flip-Flop - Testbench
`timescale 1ns / 1ps

module jk_tb;

    // Inputs
    reg j;
    reg k;
    reg clk;
    reg rst;

    // Output
    wire q;

    // Instantiate the Unit Under Test
    jk_ff uut (
        .j(j),
        .k(k),
        .clk(clk),
        .rst(rst),
        .q(q)
    );

    // Clock generation: 10 ns period
    initial clk = 1'b0;
    always #5 clk = ~clk;

    initial begin
        // Apply reset
        rst = 1; j = 0; k = 0; #10;

        // Apply JK input combinations
        rst = 0;
        j = 0; k = 0; #10; // Hold
        j = 0; k = 1; #10; // Reset
        j = 1; k = 0; #10; // Set
        j = 1; k = 1; #10; // Toggle

        $finish;
    end

endmodule


// JK Flip-Flop truth table
// RESET | J K | Next state Q(next)
//   1   | X X |       0
//   0   | 0 0 |       Q (Hold)
//   0   | 0 1 |       0 (Reset)
//   0   | 1 0 |       1 (Set)
//   0   | 1 1 |      ~Q (Toggle)
