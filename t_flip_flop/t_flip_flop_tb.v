// T Flip-Flop - Testbench
`timescale 1ns / 1ps

module t_tb;

    // Inputs
    reg t;
    reg clk;
    reg rst;

    // Output
    wire q;

    // Instantiate the Unit Under Test
    t_ff uut (
        .t(t),
        .clk(clk),
        .rst(rst),
        .q(q)
    );

    // Clock generation: 10 ns period
    initial clk = 1'b0;
    always #5 clk = ~clk;

    initial begin
        rst = 1'b1;
        t = 1'b0;
        #10;

        rst = 1'b0;
        t = 1'b0; #10; // Hold
        t = 1'b1; #10; // Toggle
        $finish;
    end

endmodule


// T Flip-Flop truth table
// RESET | T | Next state Q(next)
//   1   | X |       0
//   0   | 0 |       Q (Hold)
//   0   | 1 |      ~Q (Toggle)
