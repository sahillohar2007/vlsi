// 3-bit Down Counter - Testbench
`timescale 1ns / 1ps

module counter_tb;

    reg clk;
    reg rst;
    wire [2:0] count;

    down_counter uut (
        .clk(clk),
        .rst(rst),
        .count(count)
    );

    // Clock generation: 10 ns period
    initial clk = 1'b0;
    always #5 clk = ~clk;

    initial begin
        rst = 1'b1;
        #12;

        rst = 1'b0;
        #88;

        $finish;
    end

endmodule


// Expected count sequence after reset is released:
// 111 -> 110 -> 101 -> 100 -> 011 -> 010 -> 001 -> 000
// 000 -> 111 -> 110 -> ... (3-bit counter wraps around)
//
// Reset is synchronous and active-high.
