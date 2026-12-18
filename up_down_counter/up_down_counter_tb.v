// 3-bit Up/Down Counter - Testbench
`timescale 1ns / 1ps

module up_down_counter_tb;

    reg clk = 0, rst, up_down;
    wire [2:0] count;

    up_down_counter uut (.clk(clk), .rst(rst), .up_down(up_down), .count(count));

    always #5 clk = ~clk;

    initial begin
        rst = 1; up_down = 1; #10;
        rst = 0;              #80;
        up_down = 0;          #80;
        $finish;
    end

endmodule
