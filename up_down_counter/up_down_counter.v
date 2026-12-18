// 3-bit Up/Down Counter - Verilog Design
// Positive-edge triggered, synchronous active-high reset
// up_down = 1 -> count up, up_down = 0 -> count down
`timescale 1ns / 1ps

module up_down_counter(
    input clk,
    input rst,
    input up_down,
    output reg [2:0] count
);

    always @(posedge clk) begin
        if (rst)
            count <= 3'b000;
        else if (up_down)
            count <= count + 1'b1;
        else
            count <= count - 1'b1;
    end

endmodule
