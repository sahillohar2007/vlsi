// T Flip-Flop - Verilog Design
// Positive-edge triggered, synchronous active-high reset
`timescale 1ns / 1ps

module t_ff(
    input t,
    input clk,
    input rst,
    output reg q
);

    always @(posedge clk) begin
        if (rst)
            q <= 1'b0;
        else if (t)
            q <= ~q;   // Toggle
        else
            q <= q;    // Hold
    end

endmodule
